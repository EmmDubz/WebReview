# WebReview — `review-full` Agent Skill

A reusable pre-launch and ongoing web application audit skill for **Antigravity** and **Cursor** covering:

1. **SEO, Performance & Frontend Engineering** — CTA above fold, meta titles/descriptions, Open Graph / Discord embeds, `robots.txt`, `sitemap.xml`, image `alt` text & compression, mobile breakpoints, loading & form error states, load speed, `HEAD` support.
2. **Defensive Security & Vulnerability Sweep** — HTTPS enforcement, secret hygiene, XSS/CSP, IDOR, `/admin` & signup gating, SQLi, upload validation, HTTP/2 Rapid Reset, long inputs, SAML/OAuth/JWT/GraphQL/WebSocket checks, 2FA replay, ReDoS, cache poisoning, spoofed IP headers, RLS, CSPRNG tokens, timing attacks, padding oracles, prototype pollution, XXE.
3. **UK/EU GDPR, ePrivacy (PECR) & Cookie Compliance** — Cookie & `localStorage` inventory (strictly necessary vs consent-requiring), `/privacy` notice checklist, sub-processors, data minimization, bounded log rotation, and cookie flags.
4. **20 Laws of UX & Cognitive Psychology** — Aesthetic-Usability, Proximity, Von Restorff, Zeigarnik, Tesler's Law, Prägnanz, Serial Position, Progressive Disclosure, Common Region, Goal-Gradient, Similarity, Recognition over Recall, Pareto, Occam's Razor, Parkinson's Law, Uniform Connectedness, Paradox of the Active User, Cognitive Load, Default Effect, and Peak-End Rule.

---

## 1-Line Install (Antigravity + Cursor)

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/EmmDubz/WebReview/main/install.ps1 | iex
```

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/EmmDubz/WebReview/main/install.sh | bash
```

**Or even simpler:** Just paste this repo URL into Antigravity or Cursor and say *"Install the `review-full` skill from https://github.com/EmmDubz/WebReview"*.

---

## Usage

In **Antigravity** or **Cursor**, ask:
> *"Run a full review of this site using `review-full`"*
