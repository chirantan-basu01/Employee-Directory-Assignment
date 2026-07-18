# Frontend Security

Scope: read-only directory over a mock API — no auth, no user-generated writes. The standards below still apply and must survive a move to a real backend.

## Input handling

- Search/filter input is treated as data, never interpolated into requests as path/query without encoding. Filtering happens client-side on typed fields; a future server-side search must URL-encode via dio's `queryParameters` (never string-concatenated URLs).
- Route parameters (`/employees/:id`) are validated by lookup — unknown IDs produce a 404 error state, not a crash.

## Data & transport

- Models parse through generated `fromJson` with typed fields — malformed API payloads throw during parse and surface as the error state, they don't propagate `dynamic` into the UI.
- Real backend checklist: HTTPS only (`baseUrl` https), certificate handling left to platform defaults, no tokens in source — use `--dart-define` or platform secure storage, never `SharedPreferences`, for credentials.
- No secrets in this repo: the mock interceptor removes any need for API keys.

## Output

- Flutter renders text as text — no HTML injection surface. Still: never build UI from unescaped rich-text/HTML received over the API without an explicit sanitizer.
- PII (emails, phones) is displayed but never logged; keep `print`/log statements free of employee records.

## Dependencies

- Every added package is a supply-chain decision: prefer stdlib/framework built-ins (this project avoided shimmer, chart, and intl packages for that reason). Review transitive deps on `flutter pub add`.
