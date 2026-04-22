# AB Detailing — Website

A static marketing site for AB Detailing, built with **Astro + Tailwind v4**
and deployed to **Fly.io** as a containerized static site served by nginx.

## Stack

- [Astro 5](https://astro.build) — static site generator
- [Tailwind CSS v4](https://tailwindcss.com) — via `@tailwindcss/vite`
- **Fraunces** (display) + **Manrope** (body) — loaded from Google Fonts
- Multi-stage **Docker** build → nginx:alpine runtime
- Zero client-side JS framework (only a tiny enhancement script for nav + reveal)

## Local development

```bash
npm install
npm run dev        # http://localhost:4321
```

## Production build

```bash
npm run build      # outputs static site to ./dist
npm run preview    # locally preview the built site
```

## Deploy to Fly.io

One-time setup (only if you haven't already):

```bash
# 1. Install flyctl: https://fly.io/docs/hands-on/install-flyctl/
# 2. Sign in
fly auth login

# 3. Create the app (reads fly.toml). This will NOT deploy yet.
fly launch --no-deploy --copy-config --name ab-detailing --region mia
```

Regular deploys:

```bash
fly deploy
```

That's it. Fly will:
1. Build the Docker image using the multi-stage `Dockerfile`
2. Run `npm run build` to produce the static `dist/`
3. Serve it from nginx on port 8080
4. Auto-HTTPS via Fly's proxy

### Attach your domain

```bash
fly certs add www.abdetailing.co
fly certs add abdetailing.co
# Then add the CNAME / A records Fly prints out at your DNS provider.
```

## Structure

```
src/
├── layouts/Layout.astro          # HTML shell, fonts, scripts
├── components/
│   ├── Nav.astro                 # Sticky nav + mobile menu
│   ├── Hero.astro                # Editorial hero + availability card
│   ├── Stats.astro               # 4 stats strip
│   ├── Services.astro            # Editorial service list
│   ├── Process.astro             # 4-step process timeline
│   ├── Gallery.astro             # Asymmetric work grid
│   ├── Testimonials.astro        # Pull quotes + review sources
│   ├── ServiceArea.astro         # Miami neighborhoods grid
│   ├── FAQ.astro                 # <details>-based accordion
│   ├── Booking.astro             # Form + contact panel
│   └── Footer.astro              # Oversized wordmark footer
├── pages/index.astro             # Page assembly
└── styles/global.css             # Design tokens in @theme
```

## Design tokens

All colors, fonts, and motion timings are declared once in
`src/styles/global.css` inside the Tailwind `@theme` block:

| Token             | Value       | Use                     |
|-------------------|-------------|-------------------------|
| `--color-ink`     | `#0A0B0D`   | Page background         |
| `--color-paper`   | `#F4F2EE`   | Body text               |
| `--color-ember`   | `#D4572A`   | Signature accent        |
| `--font-display`  | Fraunces    | Headlines, numerals     |
| `--font-body`     | Manrope     | Body text, UI           |

Change a value there and it propagates across the site.

## Replacing placeholder content

The current imagery is pulled from Unsplash for the demo. Before going live,
swap these for real photos:

- Hero image: `src/components/Hero.astro` (`<img src="https://images.unsplash.com/...`)
- Service tiles: `src/components/Services.astro` (`img` field per service)
- Gallery: `src/components/Gallery.astro` (`src` field per piece)

The phone number `(305) 555‑0138`, email `hello@abdetailing.co`, and address
`2415 NW 2nd Ave, Wynwood` are placeholders — search the repo for those
strings and replace.

The booking form currently POSTs to `/thanks` — wire it up to
[Formspree](https://formspree.io), a Fly.io backend, or any form service by
editing the `<form action="...">` attribute in `src/components/Booking.astro`.
