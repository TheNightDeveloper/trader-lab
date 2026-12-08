// Package release holds checks of the v1 release gate that span the whole code
// base. It has no code of its own.
package release

import (
	"fmt"
	"go/ast"
	"go/parser"
	"go/token"
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"testing"

	"github.com/stretchr/testify/require"
)

// Order and trading endpoints of the exchange (spot, margin, futures, user data)
// and the marks of a signed request.
var orderEndpoint = regexp.MustCompile(`(?i)(/order|/sapi/|/fapi/|/dapi/|/papi/|userDataStream|newOrder|/account|/myTrades|X-MBX-APIKEY|signature=)`)

// violations lists what in one Go file could send an order: a string naming an
// order or account endpoint, a POST helper, or an outbound request that is not a GET.
func violations(name string, src any) ([]string, error) {
	f, err := parser.ParseFile(token.NewFileSet(), name, src, 0)
	if err != nil {
		return nil, err
	}
	var out []string
	ast.Inspect(f, func(n ast.Node) bool {
		switch x := n.(type) {
		case *ast.BasicLit:
			if s, _ := strconv.Unquote(x.Value); x.Kind == token.STRING && orderEndpoint.MatchString(s) && !isPublicFundingHistory(name, s) {
				out = append(out, fmt.Sprintf("%s: string %q names an order or account endpoint", name, s))
			}
		case *ast.CallExpr:
			sel, ok := x.Fun.(*ast.SelectorExpr)
			if !ok {
				return true
			}
			switch sel.Sel.Name {
			case "Post", "PostForm":
				out = append(out, fmt.Sprintf("%s: %s call", name, sel.Sel.Name))
			case "NewRequest", "NewRequestWithContext":
				i := 0
				if sel.Sel.Name == "NewRequestWithContext" {
					i = 1
				}
				if (len(x.Args) <= i || !isGet(x.Args[i])) && !isAssistantInference(name, sel, x.Args) {
					out = append(out, fmt.Sprintf("%s: outbound request that is not a GET", name))
				}
			}
		}
		return true
	})
	return out, nil
}

const fundingHistoryReader = "../../internal/data/perpetual_funding.go"

func isPublicFundingHistory(name, endpoint string) bool {
	return filepath.ToSlash(filepath.Clean(name)) == fundingHistoryReader && endpoint == "/fapi/v1/fundingRate?"
}

func isGet(e ast.Expr) bool {
	switch x := e.(type) {
	case *ast.BasicLit:
		s, _ := strconv.Unquote(x.Value)
		return s == "GET"
	case *ast.SelectorExpr:
		return x.Sel.Name == "MethodGet"
	}
	return false
}

const assistantAdapter = "../../internal/assistant/openai.go"

// Permit only the two literal inference endpoints. The rest of the adapter is scanned.
func isAssistantInference(name string, call *ast.SelectorExpr, args []ast.Expr) bool {
	file := filepath.ToSlash(filepath.Clean(name))
	if call.Sel.Name != "NewRequestWithContext" || len(args) != 4 {
		return false
	}
	pkg, ok := call.X.(*ast.Ident)
	if !ok || pkg.Name != "http" {
		return false
	}
	method, ok := args[1].(*ast.SelectorExpr)
	if !ok || method.Sel.Name != "MethodPost" {
		return false
	}
	methodPkg, ok := method.X.(*ast.Ident)
	if !ok || methodPkg.Name != "http" {
		return false
	}
	if file == "../../internal/assistant/managed.go" {
		// Managed inference URLs come only from the fixed protocol operations
		// on a validated base. Endpoint and protocol tests exercise this path.
		target, ok := args[2].(*ast.CallExpr)
		if !ok || len(target.Args) != 0 {
			return false
		}
		method, ok := target.Fun.(*ast.SelectorExpr)
		if !ok || method.Sel.Name != "inferenceURL" {
			return false
		}
		receiver, ok := method.X.(*ast.Ident)
		return ok && receiver.Name == "p"
	}
	endpoint, literal := args[2].(*ast.BasicLit)
	return file == assistantAdapter && literal &&
		(endpoint.Value == `"https://api.openai.com/v1/chat/completions"` ||
			endpoint.Value == `"https://api.avalai.ir/v1/chat/completions"`)
}

// Release gate: outbound requests are GETs or pinned assistant inference
// POSTs. Order and account endpoints, signed requests, and order RPCs stay banned.
func TestNoCodePathCanSendARealOrder(t *testing.T) {
	root := filepath.Join("..", "..")
	files := 0
	err := filepath.WalkDir(root, func(path string, d os.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if d.IsDir() && (d.Name() == "gen" || d.Name() == "testdata" || d.Name() == "release") {
			return filepath.SkipDir
		}
		if d.IsDir() || !strings.HasSuffix(path, ".go") || strings.HasSuffix(path, "_test.go") {
			return nil
		}
		files++
		v, err := violations(path, nil)
		require.NoError(t, err)
		require.Empty(t, v)
		return nil
	})
	require.NoError(t, err)
	require.Greater(t, files, 50, "the scan saw the engine")

	protos, err := filepath.Glob(filepath.Join(root, "..", "proto", "lab", "v1", "*.proto"))
	require.NoError(t, err)
	require.NotEmpty(t, protos)
	rpc := regexp.MustCompile(`(?m)^\s*rpc\s+(\w+)`)
	for _, p := range protos {
		b, err := os.ReadFile(p)
		require.NoError(t, err)
		for _, m := range rpc.FindAllStringSubmatch(string(b), -1) {
			require.NotRegexp(t, `(?i)order|execute|submit|place|send`, m[1], "%s: rpc %s", p, m[1])
		}
	}
}

// The scan is live: a planted order call is caught.
func TestScanCatchesAnOrderCall(t *testing.T) {
	v, err := violations("probe.go", `package probe
import "net/http"
func f(c *http.Client) {
	http.Post("https://api.binance.com/api/v3/order", "application/json", nil)
	req, _ := http.NewRequest(http.MethodPost, "https://example.com", nil)
	req.Header.Set("X-MBX-APIKEY", "k")
	c.Do(req)
}`)
	require.NoError(t, err)
	require.Len(t, v, 4, "%v", v) // the URL, the Post call, the POST request, the API-key header
}

func TestAssistantInferenceExceptionIsScoped(t *testing.T) {
	const src = `package assistant
import "net/http"
func f() { http.NewRequestWithContext(ctx, http.MethodPost, "https://api.openai.com/v1/chat/completions", nil) }`
	v, err := violations(assistantAdapter, src)
	require.NoError(t, err)
	require.Empty(t, v)
	v, err = violations("internal/api/probe.go", src)
	require.NoError(t, err)
	require.Len(t, v, 1)
	v, err = violations(assistantAdapter, strings.Replace(src, "https://api.openai.com/v1/chat/completions", "https://api.binance.com/api/v3/order", 1))
	require.NoError(t, err)
	require.Len(t, v, 2)
	v, err = violations(assistantAdapter, strings.ReplaceAll(src, "api.openai.com", "api.avalai.ir"))
	require.NoError(t, err)
	require.Empty(t, v)
	v, err = violations(assistantAdapter, strings.ReplaceAll(src, "api.openai.com", "api.avalai.ir.example.com"))
	require.NoError(t, err)
	require.Len(t, v, 1)
}

func TestFundingHistoryExceptionIsReadOnlyAndScoped(t *testing.T) {
	const src = `package data
import "net/http"
func f() {
	http.NewRequest("GET", "/fapi/v1/fundingRate?"+query, nil)
}`
	v, err := violations(fundingHistoryReader, src)
	require.NoError(t, err)
	require.Empty(t, v)
	v, err = violations("internal/api/probe.go", src)
	require.NoError(t, err)
	require.Len(t, v, 1)
	for _, changed := range []string{
		strings.Replace(src, "/fapi/v1/fundingRate?", "/fapi/v1/order?", 1),
		strings.Replace(src, "/fapi/v1/fundingRate?", "/fapi/v2/account?", 1),
		strings.Replace(src, "/fapi/v1/fundingRate?", "/fapi/v1/fundingRate?signature=", 1),
		strings.Replace(src, `"GET"`, `"POST"`, 1),
		strings.Replace(src, "+query", `+"signature="+query`, 1),
	} {
		v, err = violations(fundingHistoryReader, changed)
		require.NoError(t, err)
		require.Len(t, v, 1)
	}
}
