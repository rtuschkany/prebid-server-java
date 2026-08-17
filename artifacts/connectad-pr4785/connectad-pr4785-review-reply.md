@postindustria-code Thanks for the thorough review — addressed in the latest commit:

**Code fixes**
1. Unresolved media types no longer fall back to banner; the bid is skipped and an error is returned (fixture: `unknown-imp-id.json`).
2. Switched to `jsonutil.Marshal` (request body + `imp.ext`) and `map[string]json.RawMessage` for the `imp.ext` round-trip.
3. Declared `openrtb.version: 2.6` (+ `gpp-supported`) in `connectad.yaml`.
4. Clarified `endpointUrl` in the bidder-params schema: PBS does not route on it, but if present it may still be forwarded inside `imp.ext.bidder`.

**Also done**
- Removed committed `coverage.out`
- Endpoint updated to `https://`
- Multi-format imps without `bid.mtype` are rejected instead of guessing banner (fixtures: `multi-format-without-mtype.json`, `multi-format-with-mtype.json`)

**Confirmations**
- `networkId` / `siteId` at both `imp.ext` root and `imp.ext.bidder` is intentional (endpoint requires the root-level fields).
- Audio in capabilities is intentional; the endpoint trades audio (covered by `audio.json`).

Happy to take another look when you have a moment. Thanks!
