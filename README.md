# My Site

Static HTML site with two ways to build and publish it.

| File | What it does |
|------|--------------|
| `site/` | The web pages (edit these) |
| `build.sh` | Copies `site/` to `dist/` and checks for broken local links |
| `publish.sh` | Force-pushes `dist/` to the `gh-pages` branch |
| `Jenkinsfile` | Jenkins: checkout → build → archive → publish (main only) |
| `.github/workflows/deploy.yml` | GitHub Actions: checks the site builds on every push/PR (Jenkins publishes) |

## Local
```bash
./build.sh
GITHUB_TOKEN=xxx GITHUB_REPO=CybrS07/Jenkins ./publish.sh
```

## Jenkins
1. Add a *Secret text* credential with ID `github-token` (a GitHub token with repo access).
2. Set `GITHUB_REPO` in the `Jenkinsfile`.
3. Create a Multibranch Pipeline job pointing at the repo.
4. Repo **Settings → Pages → Source: Deploy from branch → gh-pages**.

Freestyle job: same steps in an *Execute shell* build step, with `GITHUB_TOKEN` bound under Environment → Use secret text(s).
