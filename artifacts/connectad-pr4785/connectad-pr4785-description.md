### Type of change
- Bid adapter update
- Bugfix

### Description
Adds video, native, and audio support to the ConnectAd adapter with dynamic bid type resolution via `bid.mtype` (OpenRTB 2.6).

Docs: https://docs.prebid.org/dev-docs/bidders/connectad.html

### Notable behavior
- `networkId` / `siteId` are intentionally present both in `imp.ext.bidder` and at the root of `imp.ext` (required by the ConnectAd endpoint).
- `imp.ext` is preserved and forwarded (including optional Prebid.js-only `endpointUrl` inside `imp.ext.bidder`); PBS still always routes via its configured endpoint.
- Audio is intentionally included in capabilities and covered by fixtures; the endpoint trades audio.
- Multi-format impressions without `bid.mtype` are rejected instead of guessing banner.
- Endpoint switched to HTTPS; OpenRTB 2.6 + GPP declared in bidder-info.

### Review follow-ups addressed
- No silent banner fallback on unresolved media type
- `jsonutil.Marshal` / `map[string]json.RawMessage` for `imp.ext`
- Removed committed `coverage.out`
- Fixtures for unknown imp id and multi-format with/without mtype
