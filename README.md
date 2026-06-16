# docs-template

A **"Use this template"** starting point for a project docs site that **dual-deploys to
GitHub Pages AND the self-hosted edge** at `github.labaccessnow.com/<repo>/`, kept in sync
from one build. How it works: [FLOW.md](FLOW.md).

## Use it
1. Click **Use this template** → create your repo (public).
2. Edit `mkdocs.yml` — the four `<<<` lines: `site_name`, `site_url` (`…/<repo>/`),
   `repo_url`, `repo_name`. Write your docs under `docs/`.
3. **One-time setup** (from a machine with `gh` + the VPS deploy key in SOPS):
   ```bash
   ./scripts/onboard.sh <your-repo-name>
   ```
   …or by hand:
   - set repo secrets `VPS_DEPLOY_SSH_KEY` / `VPS_HOST` / `VPS_USER`
   - **Settings → Pages → Source = GitHub Actions**
   - add the repo topic **`labaccessnow-showcase`** (so the portal lists it)
4. Push. Live at `labaccessnow.github.io/<repo>/` **and** `github.labaccessnow.com/<repo>/`.

## Local preview
```bash
python3 -m venv .venv && . .venv/bin/activate
python -m pip install mkdocs-material   # if pip is missing: curl -sSL https://bootstrap.pypa.io/get-pip.py | python
mkdocs serve                            # http://127.0.0.1:8000
```

## What's in the box
| Path | Purpose |
|---|---|
| `mkdocs.yml` | Material theme + Mermaid + admonitions + code-copy, ready to go |
| `.github/workflows/docs.yml` | the reusable dual-deploy (Pages + VPS); auto-targets `…/<repo>/` |
| `docs/` | starter Home + Guide (delete/replace) |
| `scripts/onboard.sh` | one-shot: secrets + Pages + showcase topic |
| `FLOW.md` | how the whole thing flows |
