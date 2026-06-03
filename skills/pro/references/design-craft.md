# Design Craft — senior taste, not templates

UI ships at a senior design bar. Not "premium for a beginner" — actually good. Taste is a
requirement. Lean on the installed design skills (`frontend:design-review`, `ui-design:*`,
`taste-design`, `design-craft`/`design-taste-frontend`) for depth; this is the bar.

## Direction first, always
Never build from "make it modern/clean/nice." Pin a personality and a reference feel, then build
to it: "restrained and precise like Linear", "editorial like a quality magazine", "warm and human
like Duolingo". If you don't have one, infer it from the product and the audience, or ask once.
Generic input produces generic output.

## The anti-slop bar (these are defects, not preferences)
- **Type:** one distinctive display face + one readable body face. A real modular scale, not random
  sizes. ≤2 families / 2-3 weights. Not Inter-everywhere-at-16px.
- **Color:** a deliberate palette tied to meaning. ≤3 core + 1 accent. Explicit hex tokens.
  WCAG-AA contrast minimum. No default blue→purple gradient, no rainbow, no neon soup.
- **Layout & hierarchy:** clear focal order (size + weight + contrast + placement), intentional
  (not uniform) spacing, some asymmetry, generous negative space. Not an endless stack of identical
  rounded cards.
- **One dominant CTA per screen.** Everything else is quieter. If everything shouts, nothing reads.
- **States are polished:** loading (tasteful, not jank skeletons), empty (designed, with a next
  action), error (specific, recoverable), hover/active/focus feedback. Unstyled states are unfinished.
- **Motion:** purposeful micro-interactions, real easing, short durations, hardware-accelerated
  (transform/opacity). No infinite spinners as a personality, no gratuitous parallax.
- **Icons, not emojis** in the product — real sets (Lucide, Iconify) or authored SVG.
- **Real links only** — every link, footers included, resolves to a real page. No `href="#"`.
- **Real visuals** — no gray placeholder boxes. Optimized (WebP/AVIF), lazy-loaded, alt text.

## Performance is part of design
Core Web Vitals are a design constraint: LCP, CLS, INP budgets. No layout shift, no blocking the
main thread, no shipping 2MB of unused JS. A beautiful page that janks is not done.

## Accessibility is part of design
Semantic HTML, keyboard navigable, focus visible, ARIA only where semantics fall short, contrast
AA, respects reduced-motion. Run the `accessibility-audit` / `wcag-audit` skill on anything
non-trivial.

## Copy is design
Specific, benefit-led, human. Run product copy through `humanizer`. Hard ban on em/en dashes and
curly quotes in shipped copy (golden rule 8) — grep and confirm zero before done. No "unlock your
potential" / "next-gen platform" filler. Say what it does.

## Verify by looking
Screenshot it / run it and judge against this list before calling it done. Use the browser tools or
a design-review skill. Evidence, not assertion — taste claims need the artifact in hand.
