# Eco Codex deployment package

This folder contains the static Eco Codex website as a compressed, base64-split source archive.

Cloudflare Pages settings:
- Project root: `/EcoCodexDeploy`
- Build command: `bash build.sh`
- Build output directory: `public`
- Production branch: `main`

The build script reconstructs the website into `public/`. The project is intentionally isolated from the other site in the repository root.
