# Light Tooth Legend - Netlify Deploy Package

This folder is the clean deploy package for GitHub and Netlify.

## Files

- `index.html`: the game entry file. Netlify will serve this at the site root.
- `assets/`: only the assets used by the game.
- `netlify.toml`: Netlify publish settings.
- `sync_deploy.ps1`: copies the latest local game file into this deploy package.

## First GitHub Push

Create an empty GitHub repository first, for example `light-tooth-legend`.

Open PowerShell in this folder, then run:

```powershell
git remote add origin https://github.com/YOUR_ACCOUNT/light-tooth-legend.git
git push -u origin main
```

## Connect Netlify

1. Netlify: Add new site.
2. Import an existing project.
3. Pick GitHub and select this repository.
4. Build command: leave empty.
5. Publish directory: `.`
6. Deploy site.

After that, every `git push` to GitHub will trigger a Netlify deploy.

## Updating The Game Later

After editing the original local game file, open PowerShell in this folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\sync_deploy.ps1
git add .
git commit -m "Update game"
git push
```


## Netlify Environment Variable For The Intro Video

Because the intro video uses Git LFS, add this in Netlify before the first deploy finishes:

- Key: `GIT_LFS_ENABLED`
- Value: `true`

Set it in Netlify UI: Project configuration > Environment variables. Netlify documents this as a build environment variable that must be set in the UI, CLI, or API instead of `netlify.toml`.
## Important Video Note

`assets/intro_oral_health_2026.mp4` is larger than GitHub's normal 100 MB single-file limit, so this repo tracks it with Git LFS.

If the intro video does not load after deployment, the most reliable fix is to compress the video below 100 MB and commit it as a normal file. Netlify Large Media is deprecated for new setup, so Git LFS support and bandwidth should be checked in GitHub/Netlify if you keep the current large video.