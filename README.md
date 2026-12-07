# Fan Lab (NeuroDMRI)

Official GitHub Pages + Jekyll static website for **Fan's Lab (NeuroDMRI)**, led by Prof. Fan Zhang at the School of Information and Communication Engineering, University of Electronic Science and Technology of China (UESTC).

## Pages

- `Home`: Lab moments photo carousel, overview, and recent highlights.
- `Publications`: Reverse chronological archive of 220 publications (2013–2026).
- `People`: Principal Investigator Prof. Fan Zhang and lab member profiles.
- `Project`: Open-source neuroimaging software platforms (SlicerDSpace, dMRI-Agent, SlicerDMRI, WMA) and research directions.
- `Collaborations`: Academic, clinical, and open-source neuroimaging collaborations and public atlases.
- `News`: Awards, invited talks, flagship publications, and lab milestones.
- `Search`: Lightweight front-end search overlay.

## Local Preview

```powershell
bundle install
bundle exec jekyll serve --port 4011
```

Local URL:

```text
http://127.0.0.1:4011/
```

LAN URL, only for devices on the same network:

```text
http://192.168.1.200:4011/
```

## Public Access

`192.168.1.200` is a private LAN address and cannot be accessed by everyone on the internet. For public access, publish this repository with GitHub Pages. The included workflow builds the site with:

```text
bundle exec jekyll build
```

and deploys the generated `_site` directory through GitHub Actions.

## Security Notes

This is a static site with no backend, no database, no authentication, and no private user data store. Search rendering uses DOM APIs and `textContent`, not `innerHTML`.
