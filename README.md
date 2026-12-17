<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.svg">
    <img src=".github/assets/banner-light.svg" width="100%" alt="monCAPTCHA: A playable challenge, with a verify service for your backend.">
  </picture>
</p>

<p align="center"><strong>A playable challenge, with a verify service for your backend.</strong></p>

<div align="center">

<a href="https://arumes31.github.io/mon-captcha/">
  <img src="assets/logo.png" width="170" height="170"
       alt="monCAPTCHA — a red cyber-wolf emblem on a circular tech badge">
</a>

# monCAPTCHA

**A first-person 3D voxel game that proves you're human by making you play, not squint at distorted text.**

[![CI](https://github.com/arumes31/mon-captcha/actions/workflows/ci.yml/badge.svg)](https://github.com/arumes31/mon-captcha/actions/workflows/ci.yml)
[![CodeQL](https://github.com/arumes31/mon-captcha/actions/workflows/codeql.yml/badge.svg)](https://github.com/arumes31/mon-captcha/actions/workflows/codeql.yml)
[![Build and push GHCR image](https://github.com/arumes31/mon-captcha/actions/workflows/docker-ghcr.yml/badge.svg)](https://github.com/arumes31/mon-captcha/actions/workflows/docker-ghcr.yml)
[![Pages](https://github.com/arumes31/mon-captcha/actions/workflows/pages.yml/badge.svg)](https://github.com/arumes31/mon-captcha/actions/workflows/pages.yml)
[![GHCR](https://img.shields.io/badge/ghcr.io-arumes31%2Fmon--captcha-blue?logo=docker)](https://github.com/arumes31/mon-captcha/pkgs/container/mon-captcha)
[![Live demo](https://img.shields.io/badge/demo-play%20now-2ea44f?logo=github)](https://arumes31.github.io/mon-captcha/)
[![License: MIT](https://img.shields.io/badge/license-MIT-yellow)](LICENSE)

</div>

Catch six capture-points' worth of wandering creatures in a procedurally generated golden-hour valley — swim, wade, spelunk, and throw capture balls Palworld-style — and the CAPTCHA hands your page a token your backend can verify.

---

## Try it

<a href="https://arumes31.github.io/mon-captcha/">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/captcha-banner-dark.svg">
    <img src="assets/captcha-banner.svg" width="316" height="90"
         alt="I'm not a robot — monCAPTCHA. Click to play the live demo.">
  </picture>
</a>

☝️ **Click the checkbox.** It opens the real game at
**[arumes31.github.io/mon-captcha](https://arumes31.github.io/mon-captcha/)** — no install, no
sign-up, works on phones. Catch six capture-points' worth of creatures and the HUD flips to
solved. ([diagnostic build](https://arumes31.github.io/mon-captcha/test.html) — same game with a
live panel showing fps, quality tier and capture count.)

> [!NOTE]
> The image above is a still of the control `embed/monster-captcha.js` renders, not the widget
> itself — GitHub strips `<script>` and `<iframe>` from READMEs, so nothing can actually run
> here. The link is the interactive part. The demo runs the game's **direct API** path; the
> full widget flow (`/challenge` → signed token → `/siteverify`) needs `server/verify.mjs`
> running, which a static Pages host can't provide — see
> [Integrating it in your site](#integrating-it-in-your-site).

---

## Features

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/features-dark.svg">
  <img src=".github/assets/features-light.svg" width="100%" alt="3D challenge, Procedural maps, Keyboard and touch, Static demo, Signed responses, Backend verification">
</picture>


- Play the buildless voxel challenge on the [public demo](https://arumes31.github.io/mon-captcha/).
- Host the static game separately from any site-key material.
- Integrate the widget and verify signed responses against your own verifier.
- Support keyboard/mouse and touch input; see [Controls](#controls).

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/how-it-works-dark.svg">
  <img src=".github/assets/how-it-works-light.svg" width="100%" alt="Start a challenge; Complete the game; Verify the response">
</picture>


The public container serves only the game and its static assets. It does not
run the Node.js verification service. A production integration has three
separate parts: the widget starts a challenge, the player completes it, and
your backend verifies the result. See the [integration guide](docs/integration-guide.md#integrating-it-in-your-site)
before embedding it in a real site.

## Quick start

No install is needed to [play the public demo](https://arumes31.github.io/mon-captcha/).
To serve the game locally, clone this repository and run:

```bash
docker compose -f docker-compose.ghcr.yml up -d
```

Open [http://localhost:8080](http://localhost:8080). The bundled deployment
file pulls `ghcr.io/arumes31/mon-captcha:latest` for Linux amd64 or arm64.
For an isolated browser test, use:

```bash
docker run --rm -p 127.0.0.1:8080:80 ghcr.io/arumes31/mon-captcha:latest
```

Back up any separate verifier configuration and site-key material before
upgrading. The static game container does not hold those secrets. To update
the Compose deployment, run:

```bash
docker compose -f docker-compose.ghcr.yml pull
docker compose -f docker-compose.ghcr.yml up -d
```

<details>
<summary>Build locally or serve without Docker</summary>

- Local Compose build: `docker compose up -d --build`.
- [Static file-server guide](docs/integration-guide.md#option-a--any-static-file-server):
  keep server code, tooling and keys outside the served directory.

</details>

## Controls

| Action | Desktop | Touch |
| --- | --- | --- |
| Move | `WASD` / Arrow keys | Bottom-left analog joystick |
| Look | Mouse (pointer-locked) | Drag anywhere on the right side of the screen |
| Jump | `Space` | Jump button |
| Crouch | `Ctrl` / `C` (hold) | Crouch button (toggle) |
| Throw capture ball | Click | Throw button |
| Pause | `Esc` (releases pointer lock) | Pause button |

Touch mode is detected automatically — nothing to configure.

## Integrating it in your site

The Pages demo does not run a verifier. Use the
[backend and site-key setup](docs/integration-guide.md#integrating-it-in-your-site)
and read the [performance and compatibility notes](docs/integration-guide.md#performance--compatibility).
Do not publish site-key files or verifier secrets in the static web root.

## Contributing

See [testing and CI](docs/integration-guide.md#testing--ci) and the
[development workflow](docs/integration-guide.md#contributing).

## License

[MIT](LICENSE).
