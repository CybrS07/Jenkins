# My Site

Static HTML site with two ways to build and publish it.

| File | What it does |
|------|--------------|
| `site/` | The web pages (edit these) |
| `build.sh` | Copies `site/` to `dist/` and checks for broken local links |
| `publish.sh` | Force-pushes `dist/` to the `gh-pages` branch |
| `Jenkinsfile` | Jenkins: checkout → build → archive → publish (main only) |
| `.github/workflows/deploy.yml` | GitHub Actions: build on every push/PR, deploy to Pages on main |

## Local
```bash
./build.sh
GITHUB_TOKEN=xxx GITHUB_REPO=your-user/my-site ./publish.sh
```

## GitHub Actions
Repo **Settings → Pages → Source: GitHub Actions**. Push to `main`.

## Jenkins
1. Add a *Secret text* credential with ID `github-token` (a GitHub token with repo access).
2. Set `GITHUB_REPO` in the `Jenkinsfile`.
3. Create a Multibranch Pipeline job pointing at the repo.
4. Repo **Settings → Pages → Source: Deploy from branch → gh-pages**.

Use one deploy route, not both: Pages can only have one source.
