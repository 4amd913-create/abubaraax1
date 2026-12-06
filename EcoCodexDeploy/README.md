# Eco Codex — deployment source

The live website is hosted on Vercel:

- Production URL: https://eco-codex-cbnvhncbbvc-7509.vercel.app
- Vercel project: `eco-codex`
- Source repository: https://github.com/4amd913-create/abubaraax1
- Source folder: `EcoCodexDeploy/parts/`
- Production branch: `main`

## How live updates work

The Vercel site serves the current website archive from the `parts/part-*.b64` files on the GitHub `main` branch. The hosted function refreshes its in-memory copy every 15 seconds. When the website archive parts are updated on `main`, the live pages pick up the new version automatically without a separate Vercel deployment.

For a website content/code change:
1. Rebuild the website archive with the top-level folder `EcoCodex_Structure/`.
2. Base64-encode the gzipped tar archive and split it into the ordered part files.
3. Replace the `parts/part-*.b64` files on `main` in one commit.
4. Keep the part naming sequence in sync with the Vercel serving function.

## Local reconstruction

To reconstruct the static website locally:

```bash
bash build.sh
```

The output is written to `public/`. The folder is isolated from the other site files in the repository root.
