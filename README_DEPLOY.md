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

## Intro Video Note

`assets/intro_oral_health_2026.mp4` has been compressed for web playback: 720p, 30fps, about 16 MB. Keep future intro videos below 100 MB so GitHub and Netlify can serve them as normal files without Git LFS.