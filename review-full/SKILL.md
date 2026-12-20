---
name: review-full
description: >-
  Comprehensive pre-launch and ongoing web application audit covering SEO & performance,
  defensive security & vulnerability checks, UK/EU GDPR & cookie compliance, and 20 classic
  Laws of UX & cognitive psychology. Trigger when the user asks for a full site review,
  launch readiness check, security/UX/GDPR sweep, or invokes /review-full.
---

# Full Website Audit (`review-full`)

Conduct an evidence-based, non-destructive audit of the target codebase (and live URL if provided). Every item MUST be verified against actual source files, templates, configs, or live HTTP headers — never guess.

Grade every item as one of:
- **PASS** — Verified implemented and solid.
- **PARTIAL** — Present but missing edge-case hardening or polish.
- **GAP** — Missing or misconfigured; include concrete remediation.
- **N/A** — Explicitly not applicable to this stack (state why in 1 phrase).

Write the full structured report to a user-facing markdown artifact (`<project>_full_audit_report.md`) with clickable `file:///` links, then summarize the top prioritized quick wins in chat and offer to apply them.

---

## 1. SEO, Performance & Frontend Engineering

Inspect templates, routes, static assets, CSS, JS, and live headers/timing:

1. **CTA above fold** — Primary call-to-action visible without scrolling on desktop & mobile.
2. **Meta `<title>` per page** — Unique, descriptive `<title>` on every route/template.
3. **Meta description per page** — `<meta name="description">` present and tailored per public page.
4. **Open Graph & Social preview image** — `og:title`, `og:description`, `og:image` (ideally `1200×630`), `og:url`, `og:type`, `twitter:card` for rich Discord/social embeds.
5. **`robots.txt`** — Explicit app-served `/robots.txt` allowing public pages and disallowing private/admin/auth paths.
6. **`sitemap.xml`** — Valid XML sitemap listing indexable public URLs.
7. **`alt` text on every image** — Every `<img>` has meaningful `alt` (or `alt=""` if purely decorative).
8. **Mobile breakpoints & mobile-friendly layout** — Responsive grid/flex breakpoints, `viewport` meta, `44px` minimum touch targets, scrollable tables, no horizontal overflow.
9. **Sticky mobile CTA** — Evaluate whether a sticky mobile CTA improves conversion without cluttering short pages.
10. **Loading states** — Submit buttons disable / show pending feedback on async or POST submissions to prevent double-submits.
11. **Form error states** — Clear, accessible error banners and/or inline validation; no untrusted `?error=`/`?notice=` URL spoofing.
12. **Compress images & asset hygiene** — Check file sizes in `static/`, flag oversized/unused assets, recommend WebP or PNG optimization.
13. **Check load speed & `HEAD` support** — Measure live TTFB, total transfer size, third-party requests on landing, and verify `HEAD /` does not `405`.

---

## 2. Defensive Security & Vulnerability Sweep

Inspect auth, session handling, middleware, templates, JS, DB access, and reverse-proxy/edge headers (strictly defensive review; never generate exploit payloads):

1. **Hide API keys / API key in browser** — Zero server secrets or private keys leaked in HTML, JS bundles, sourcemaps, or cookies.
2. **Force HTTPS** — Verify `http://` `301`-redirects to `https://` (edge and/or `X-Forwarded-Proto` middleware) + `Strict-Transport-Security` header.
3. **Spam & abuse protection** — Rate limiting on auth/mutations, edge bot protection, idempotency keys on financial/mutating POSTs.
4. **XSS / Script in username** — Auto-escaping enabled in templates, no unsafe `|safe`/`innerHTML`/`dangerouslySetInnerHTML` on untrusted data, strict Content-Security-Policy (with nonces where applicable).
5. **IDOR / Change ID in URL** — Every resource route verifies ownership/authorization server-side against the authenticated session user, never trusting client-supplied user IDs.
6. **Typing `/admin` & admin/signup gating** — Unauthenticated `/admin` returns `404` or strict auth redirect; admin routes verify live role/permission + MFA/step-up; signup cannot escalate privileges.
7. **SQL injection (querying database)** — Strictly parameterized queries / ORM bindings; zero string-formatted SQL.
8. **File upload validation (upload non-photo)** — If uploads exist: validate MIME + magic bytes, size caps, randomized filenames, isolated storage, no execution. (Mark `N/A` if no uploads.)
9. **HTTP/2 Rapid Reset (CVE-2023-44487)** — Verify edge/proxy HTTP/2/3 termination and stream limits.
10. **52-char username / long inputs** — Explicit `maxlength` on inputs + server-side length validation + CSS `overflow-wrap` / truncation so long strings cannot break layouts or DB constraints.
11. **SAML bypass** — If SAML is used: verify signature wrapping protection, strict XML canonicalization, audience/recipient checks. (`N/A` if unused.)
12. **OAuth email spoof** — Verify accounts bind to immutable provider IDs (not unverified emails), PKCE + `state` CSRF validation.
13. **GraphQL aliases / batching** — If GraphQL exists: depth/complexity/alias limits. (`N/A` if unused.)
14. **2FA code replay / relay** — TOTP step anti-replay (`last_used_step`), strike lockout, single-use WebAuthn challenges with user verification.
15. **ReDoS regex** — Audit all regexes for catastrophic backtracking (nested quantifiers).
16. **JWT `alg` confusion** — Verify explicit algorithm allowlist (or custom fixed HMAC without JWT `alg` header).
17. **Request smuggling** — Verify proxy/edge HTTP normalization and single parser boundary.
18. **Cache poisoning** — Dynamic/authenticated pages are `DYNAMIC`/`no-store`; forwarded headers only trusted from explicit proxy IPs.
19. **Spoofed IP header** — `X-Forwarded-For`, `CF-Connecting-IP`, `X-Forwarded-Host` ignored unless peer IP is in `TRUSTED_PROXY_IPS`.
20. **Views bypass RLS** — If Postgres/Supabase is used, verify views use `security_invoker = true` and RLS is enabled. (`N/A` if unused.)
21. **`Math.random` tokens** — All security tokens/nonces/keys use CSPRNG (`secrets`, `crypto.randomUUID`, `crypto.getRandomValues`), never `Math.random` or Python `random`.
22. **Timing attacks** — All MAC, CSRF, state, password, and OTP comparisons use constant-time `hmac.compare_digest` / `secrets.compare_digest`.
23. **Padding oracle** — Authenticated encryption (AEAD / Fernet encrypt-then-MAC) rather than unauthenticated CBC.
24. **Prototype pollution** — Audit JS for unsafe recursive merge or dynamic bracket assignment from untrusted input.
25. **XXE file read** — Audit XML parsers for external entity disabling (`defusedxml` or no XML parsing).
26. **WebSocket hijack** — If WebSockets exist: check `Origin` validation and authenticated handshake. (`N/A` if unused.)

---

## 3. UK/EU GDPR, ePrivacy (PECR) & Cookie Compliance

1. **Cookie & Storage Inventory** — Audit every `set_cookie`, `localStorage`, and `sessionStorage` call. Classify each as:
   - *Strictly necessary* (auth sessions, CSRF/OAuth state, MFA challenges, one-time flash notices, user-clicked UI theme preference in `localStorage`) → exempt from consent banner.
   - *Non-essential* (analytics, ads, third-party tracking) → requires opt-in consent banner BEFORE loading.
2. **Privacy & Cookies Notice (`/privacy`)** — Linked clearly in the footer; transparently lists:
   - Controller identity & contact channel (e.g., Discord server ticket or support contact — avoid exposing personal home/email unnecessarily).
   - Table of every cookie & `localStorage` key (name, type, purpose, duration).
   - Data processed & GDPR Art. 6 lawful bases (Contract, Legitimate Interests, Security).
   - Sub-processors / third-party requests (e.g. Cloudflare, Discord OAuth/CDN, Google Fonts, external APIs).
   - Retention periods & user rights (access, export/CSV, self-serve account closure/erasure where feasible, session/MFA revocation).
3. **Data Minimization & Log Hygiene** — Request minimal OAuth scopes (`identify` only if email isn't needed); verify container/server logs have bounded rotation (`max-size`, `max-file`) so IP addresses aren't retained indefinitely.
4. **Cookie Security Flags** — `HttpOnly`, `Secure` (in prod), `SameSite=Lax` (or `Strict`), `__Host-` prefix where single-host.

---

## 4. 20 Laws of UX & Cognitive Psychology

Evaluate each principle against the actual UI and note concrete strengths or improvements:

1. **Aesthetic-Usability Effect** — Does visual craft inspire immediate trust and perceived ease of use?
2. **Law of Proximity** — Are related metrics, labels, and actions tightly grouped?
3. **Von Restorff (Isolation) Effect** — Do primary CTAs and destructive actions visually stand apart?
4. **Zeigarnik Effect** — Are incomplete tasks (pending deposits, offers, unverified MFA) gently surfaced until completed?
5. **Tesler's Law** — Is unavoidable domain complexity absorbed by the system rather than pushed onto the user?
6. **Law of Prägnanz** — Are layouts, typography scale, and visual hierarchy as simple and clear as possible?
7. **Serial Position Effect** — Are the most important navigation items placed first and last?
8. **Progressive Disclosure** — Are advanced/destructive/secondary controls tucked behind dedicated views or confirmations?
9. **Law of Common Region** — Do cards, borders, and dividers clearly group related content?
10. **Goal-Gradient Effect** — Do progress meters, lockup schedules, or multi-step flows show proximity to completion?
11. **Law of Similarity** — Do interactive elements share consistent button, badge, and typographic patterns?
12. **Recognition over Recall** — Do dropdowns, search helpers, or recent-item hints reduce memorizing IDs/codes?
13. **Pareto Principle (80/20)** — Do primary screens surface the 20% of actions used 80% of the time?
14. **Occam's Razor** — Is unnecessary decorative copy, badge clutter, or redundant UI stripped away?
15. **Parkinson's Law** — Are forms minimal, focused, and fast (e.g. autofocus on single-field verification screens)?
16. **Uniform Connectedness** — Are linked items visually connected via shared surfaces, lines, or containers?
17. **Paradox of the Active User** — Can users accomplish core tasks immediately without reading a manual?
18. **Cognitive Load** — Is visual noise minimized and mode separation (e.g. Client vs Staff) unmistakable?
19. **Default Effect** — Are default settings (theme, routing, non-destructive options) safe and sensible?
20. **Peak-End Rule** — Are key moments (opening overview, completing a primary action) memorable and decisive?
