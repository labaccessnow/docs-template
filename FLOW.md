# How docs flow to the web

GitHub is the source of truth. One `git push` builds the MkDocs site and deploys it to
**two mirrors from the same build** (so they can't drift):

```
git push  →  build (MkDocs)  ┌─ GitHub Pages   labaccessnow.github.io/<repo>/   (free, always-on)
                             └─ Oracle VPS     github.labaccessnow.com/<repo>/   (self-hosted, behind BunkerWeb)
```

The VPS deploy uses a deploy key locked (via an `rrsync` forced-command) to the
`github` docroot, and targets `…/<repo>/` automatically from `$GITHUB_REPOSITORY` —
nothing per-repo to edit.

The projects portal at **github.labaccessnow.com** auto-lists any public repo tagged
**`labaccessnow-showcase`** (rebuilds on push + daily).

## Onboard a new project
1. **Use this template** → new public repo.
2. Edit `mkdocs.yml` (the four `<<<` lines) + write `docs/`.
3. `./scripts/onboard.sh <repo>` (sets the 3 secrets, enables Pages, tags for the portal),
   or do those three things by hand (see README).
4. Push → live at both URLs; the portal lists it on its next build.
