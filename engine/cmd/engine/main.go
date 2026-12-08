// Command engine runs the research engine: Connect API, static web app, scheduler and
// workers. It binds to loopback only.
package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"flag"
	"fmt"
	"io"
	"log/slog"
	"net"
	"net/http"
	"net/url"
	"os"
	"os/signal"
	"runtime"
	"strings"
	"time"

	"github.com/labstack/echo/v5"
	"github.com/labstack/echo/v5/middleware"

	"tradinglab/engine/internal/api"
	"tradinglab/engine/internal/assistant"
	"tradinglab/engine/internal/backup"
	"tradinglab/engine/internal/clock"
	"tradinglab/engine/internal/data"
	"tradinglab/engine/internal/experiment"
	"tradinglab/engine/internal/gen/lab/v1/labv1connect"
	"tradinglab/engine/internal/jobs"
	"tradinglab/engine/internal/loop"
	"tradinglab/engine/internal/report"
	"tradinglab/engine/internal/search"
	"tradinglab/engine/internal/store"
)

var version = "dev" // set with -ldflags "-X main.version=..."

func main() {
	if err := run(); err != nil {
		slog.Error("engine stopped", "err", err)
		os.Exit(1)
	}
}

func run() error {
	cfgPath := flag.String("config", "engine.json", "config file (JSON); missing file = defaults")
	flag.Parse()
	cfg, err := loadConfig(*cfgPath)
	if err != nil {
		return err
	}
	shadowRates, err := cfg.shadowModelRates()
	if err != nil {
		return err
	}
	var level slog.Level
	if err := level.UnmarshalText([]byte(cfg.LogLevel)); err != nil {
		return fmt.Errorf("log_level: %w", err)
	}
	slog.SetDefault(slog.New(slog.NewTextHandler(os.Stderr, &slog.HandlerOptions{Level: level})))

	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt)
	defer stop()

	st, err := store.Open(ctx, cfg.DatabaseURL)
	if err != nil {
		return fmt.Errorf("database (%s): %w", redact(cfg.DatabaseURL), err)
	}
	defer st.Close()
	if err := data.SeedInstruments(ctx, st.Queries); err != nil {
		return err
	}
	if err := experiment.SeedLibrary(ctx, st); err != nil {
		return err
	}
	build, err := buildHash()
	if err != nil {
		return err
	}
	limiter := jobs.NewLimiter(jobs.ResearchSlots(runtime.NumCPU(), cfg.ResearchShare))
	memory := jobs.NewMemory(int64(cfg.ResearchMemoryMiB) << 20)
	slog.Info("research share", "slots", limiter.Size(), "cpus", runtime.NumCPU(), "active_memory_mib", cfg.ResearchMemoryMiB)

	var live *data.Live
	if len(cfg.LiveSymbols) > 0 {
		live = &data.Live{
			Store: st, HTTP: http.DefaultClient, BaseURL: data.LiveBaseURL, Clock: clock.Wall{},
			Delay: cfg.ingestDelay(), Symbols: cfg.LiveSymbols, Backfill: time.Hour,
		}
		go live.Run(ctx)
	}
	market := &api.Market{Store: st, Clock: clock.Wall{}, Live: liveSource(live), Build: build, Symbols: cfg.LiveSymbols, Limiter: limiter}
	assistantService := &api.Assistant{Store: st, Clock: clock.Wall{}, DailyRequests: cfg.AssistantDailyRequests}
	secret := os.Getenv("TRADINGLAB_AI_AGENT_ENCRYPTION_KEY")
	if secret == "" {
		secret = os.Getenv("TRADINGLAB_AVALAI_ENCRYPTION_KEY")
	}
	if secret != "" {
		encryption, err := api.AgentEncryption(secret)
		if err != nil {
			slog.Warn("AI Agent key storage disabled", "err", err)
		}
		assistantService.KeyEncryption = encryption
	}
	if err := assistantService.MigrateAgentSettings(ctx); err != nil {
		slog.Warn("AI Agent settings migration deferred", "err", err)
	}
	if key := strings.TrimSpace(os.Getenv("TRADINGLAB_ASSISTANT_API_KEY")); key != "" && cfg.AssistantDailyRequests > 0 {
		assistantService.Provider = assistant.NewOpenAI(key)
	}
	shadowService := &api.Shadow{Market: market, Assistant: assistantService, ModelRates: shadowRates}
	go shadowService.RunShadow(ctx)
	paperService := &api.Paper{Market: market}
	go paperService.RunPaper(ctx)
	if live != nil {
		go market.RunMarketScans(ctx)
	}

	fxSvc := &api.Fx{Store: st, Clock: clock.Wall{}}
	health := &api.Health{Clock: clock.Wall{}, Version: version, Workers: int32(cfg.Workers), Every: time.Second, Live: liveSource(live), Rates: fxSvc}
	dataSvc := &api.Data{
		Store: st, Live: live, Clock: clock.Wall{},
		Importer: data.Importer{Store: st, HTTP: http.DefaultClient, BaseURL: data.ArchiveBaseURL, Delay: cfg.ingestDelay(), Clock: clock.Wall{}, Memory: memory},
	}
	sc := echo.StartConfig{
		Address:         cfg.Listen,
		HideBanner:      true,
		HidePort:        true,
		GracefulTimeout: 5 * time.Second,
		ListenerAddrFunc: func(a net.Addr) {
			slog.Info("engine listening", "addr", "http://"+a.String(), "version", version, "web_dir", cfg.WebDir)
		},
		BeforeServeFunc: func(s *http.Server) error {
			s.ReadHeaderTimeout = 5 * time.Second
			return nil
		},
	}
	reports := report.Service{Store: st, Version: version, Build: report.CurrentBuild(build), Parallel: limiter.Size(), Memory: memory, Cache: report.NewDatasetCache(4)}
	sched := &search.Scheduler{Store: st, Reports: reports, Limiter: limiter, Build: build}
	go func() {
		if err := sched.Run(ctx); err != nil {
			slog.Error("research queue stopped", "err", err)
		}
	}()
	if cfg.BackupDir != "" {
		go (&backup.Nightly{URL: cfg.DatabaseURL, Dir: cfg.BackupDir, HourUTC: cfg.BackupHourUTC, Keep: cfg.BackupKeep, Clock: clock.Wall{}}).Run(ctx)
	}
	learning := &loop.Loop{Store: st, Clock: clock.Wall{}, Limiter: limiter, Memory: memory}
	go func() {
		if err := learning.Run(ctx); err != nil {
			slog.Error("learning loop stopped", "err", err)
		}
	}()
	if err := sc.Start(ctx, newServer(cfg,
		route(labv1connect.NewHealthServiceHandler(health)),
		route(labv1connect.NewDataServiceHandler(dataSvc)),
		route(labv1connect.NewMarketServiceHandler(market)),
		localAssistantRoute(labv1connect.NewAssistantServiceHandler(assistantService)),
		route(labv1connect.NewShadowServiceHandler(shadowService)),
		route(labv1connect.NewPaperServiceHandler(paperService)),
		route(labv1connect.NewDailyReviewServiceHandler(&api.DailyReview{Paper: paperService})),
		route(labv1connect.NewFxServiceHandler(fxSvc)),
		route(labv1connect.NewReportServiceHandler(&api.Report{Svc: reports, Limiter: limiter})),
		route(labv1connect.NewPnlServiceHandler(&api.Pnl{Svc: reports, Limiter: limiter})),
		route(labv1connect.NewExperimentServiceHandler(&api.Experiment{Store: st, Scheduler: sched, Limiter: limiter})),
		route(labv1connect.NewLibraryServiceHandler(&api.Library{Store: st})),
		route(labv1connect.NewLearningServiceHandler(&api.Learning{Store: st, Loop: learning})),
		route((&api.Chart{Svc: reports, Clock: clock.Wall{}}).Handler()),
	)); err != nil {
		return fmt.Errorf("serve: %w", err)
	}
	return nil
}

// apiRoute is a Connect service: its path prefix and handler.
type apiRoute struct {
	path string
	h    http.Handler
}

func route(path string, h http.Handler) apiRoute { return apiRoute{path, h} }

func localAssistantRoute(path string, h http.Handler) apiRoute {
	return route(path, http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		// Treat loopback origins as the local UI trust boundary even for calls
		// whose response the browser would block after a cross-origin write.
		origin := r.Header.Get("Origin")
		if !isLoopbackOrigin("http://"+r.Host) || (origin != "" && !isLoopbackOrigin(origin)) {
			http.Error(w, "loopback required", http.StatusForbidden)
			return
		}
		w.Header().Set("Cache-Control", "no-store")
		h.ServeHTTP(w, r)
	}))
}

func newServer(cfg Config, routes ...apiRoute) *echo.Echo {
	e := echo.New()
	e.Use(middleware.Recover())
	// A dev server on another loopback port (flutter run) may call the API.
	// Non-loopback origins get no CORS headers, so browsers block them.
	e.Use(middleware.CORSWithConfig(middleware.CORSConfig{
		UnsafeAllowOriginFunc: func(_ *echo.Context, o string) (string, bool, error) {
			return o, isLoopbackOrigin(o), nil
		},
		AllowMethods:  []string{http.MethodGet, http.MethodPost, http.MethodOptions},
		AllowHeaders:  []string{"Content-Type", "Connect-Protocol-Version", "Connect-Timeout-Ms", "Connect-Content-Encoding", "Connect-Accept-Encoding"},
		ExposeHeaders: []string{"Connect-Content-Encoding", "Grpc-Status", "Grpc-Message"},
	}))

	for _, r := range routes {
		e.Any(r.path+"*", echo.WrapHandler(r.h))
	}

	if cfg.WebDir != "" {
		// HTML5 mode serves index.html for unknown paths so go_router routes deep-link.
		e.Use(middleware.StaticWithConfig(middleware.StaticConfig{Filesystem: os.DirFS(cfg.WebDir), HTML5: true}))
	}
	return e
}

func isLoopbackOrigin(o string) bool {
	u, err := url.Parse(o)
	if err != nil || u.Scheme != "http" {
		return false
	}
	h := u.Hostname()
	ip := net.ParseIP(h)
	return strings.EqualFold(h, "localhost") || ip != nil && ip.IsLoopback()
}

// redact hides the password in a database URL for logs and errors.
func redact(dsn string) string {
	u, err := url.Parse(dsn)
	if err != nil {
		return "(unparseable url)"
	}
	return u.Redacted()
}

// liveSource avoids handing Health a typed-nil *data.Live.
func liveSource(l *data.Live) api.LiveSource {
	if l == nil {
		return nil
	}
	return l
}

// buildHash identifies the running code: the SHA-256 of the engine binary. It is
// part of every run-cache key, so any code change invalidates cached results.
func buildHash() (string, error) {
	exe, err := os.Executable()
	if err != nil {
		return "", fmt.Errorf("build hash: %w", err)
	}
	f, err := os.Open(exe)
	if err != nil {
		return "", fmt.Errorf("build hash: %w", err)
	}
	defer func() { _ = f.Close() }()
	h := sha256.New()
	if _, err := io.Copy(h, f); err != nil {
		return "", fmt.Errorf("build hash: %w", err)
	}
	return hex.EncodeToString(h.Sum(nil)), nil
}
