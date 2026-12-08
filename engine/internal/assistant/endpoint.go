package assistant

import (
	"context"
	"errors"
	"net"
	"net/http"
	"net/netip"
	"net/url"
	"regexp"
	"strings"
	"time"
)

var errEndpoint = errors.New("assistant endpoint must be public HTTPS")
var endpointHost = regexp.MustCompile(`^[a-zA-Z0-9.-]+$`)
var endpointPath = regexp.MustCompile(`^(/[a-zA-Z0-9._~-]+)*/?$`)

func ValidateBaseURL(raw string) (string, error) {
	u, err := url.Parse(strings.TrimSpace(raw))
	if err != nil || u.Scheme != "https" || u.Hostname() == "" || u.User != nil ||
		u.ForceQuery || u.RawQuery != "" || u.Fragment != "" || u.RawPath != "" || !endpointPath.MatchString(u.Path) {
		return "", errEndpoint
	}
	host := u.Hostname()
	if addr, err := netip.ParseAddr(host); err == nil {
		if !publicIP(addr) || addr.Zone() != "" {
			return "", errEndpoint
		}
	} else if !endpointHost.MatchString(host) || !strings.Contains(strings.TrimSuffix(host, "."), ".") {
		return "", errEndpoint
	}
	for part := range strings.SplitSeq(u.Path, "/") {
		if part == "." || part == ".." {
			return "", errEndpoint
		}
	}
	u.Host = strings.ToLower(u.Host)
	u.Path = strings.TrimSuffix(u.Path, "/")
	return u.String(), nil
}

var blockedNetworks = []netip.Prefix{
	netip.MustParsePrefix("0.0.0.0/8"), netip.MustParsePrefix("100.64.0.0/10"),
	netip.MustParsePrefix("192.0.0.0/24"), netip.MustParsePrefix("192.0.2.0/24"),
	netip.MustParsePrefix("198.18.0.0/15"), netip.MustParsePrefix("198.51.100.0/24"),
	netip.MustParsePrefix("203.0.113.0/24"), netip.MustParsePrefix("240.0.0.0/4"),
	netip.MustParsePrefix("2001::/23"), netip.MustParsePrefix("2001:db8::/32"),
	netip.MustParsePrefix("2002::/16"),
}
var globalIPv6 = netip.MustParsePrefix("2000::/3")

func publicIP(addr netip.Addr) bool {
	addr = addr.Unmap()
	if !addr.IsGlobalUnicast() || addr.IsPrivate() || (addr.Is6() && !globalIPv6.Contains(addr)) {
		return false
	}
	for _, block := range blockedNetworks {
		if block.Contains(addr) {
			return false
		}
	}
	return true
}

func publicDial(ctx context.Context, network, address string) (net.Conn, error) {
	host, port, err := net.SplitHostPort(address)
	if err != nil {
		return nil, err
	}
	addresses, err := net.DefaultResolver.LookupNetIP(ctx, "ip", host)
	if err != nil {
		return nil, err
	}
	for _, addr := range addresses {
		if !publicIP(addr) {
			return nil, errEndpoint
		}
	}
	// Dial only addresses from this checked resolution. TLS still verifies the hostname.
	dialer := net.Dialer{Timeout: 5 * time.Second}
	err = errEndpoint
	for _, addr := range addresses {
		var conn net.Conn
		conn, err = dialer.DialContext(ctx, network, net.JoinHostPort(addr.String(), port))
		if err == nil {
			return conn, nil
		}
	}
	return nil, err
}

var managedTransport = &http.Transport{
	DialContext: publicDial, TLSHandshakeTimeout: 5 * time.Second,
	IdleConnTimeout: 30 * time.Second, MaxIdleConns: 12, ForceAttemptHTTP2: true,
}

func managedHTTP(fixture *http.Client) *http.Client {
	var transport http.RoundTripper = managedTransport
	if fixture != nil {
		transport = fixture.Transport
	}
	return &http.Client{Transport: transport, CheckRedirect: func(*http.Request, []*http.Request) error {
		return http.ErrUseLastResponse
	}}
}
