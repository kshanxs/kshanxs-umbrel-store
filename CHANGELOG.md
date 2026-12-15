# Changelog

## 1.1.2

- Downloads Keeper 1.0.2, with fixes from a review of 1.0.1. Media/Movies and Media/TV are made on
  every run, even while the other apps are starting, and a failed settings check runs again a minute
  later. Nothing is moved while Radarr or Sonarr is still importing it. Symlinks in Downloads are never
  followed. Large same-name files are no longer read in full; the torrent's copy is kept. The phone
  password limit is stated in bytes, and DRY_RUN keeps no state.

## 1.1.1

- Downloads Keeper 1.0.1, with fixes from a review of 1.0.0. After seeding, a torrent's files are
  deleted only when the library has a copy of every one. Leftovers after an import move to Files
  instead of being deleted. The report in Downloads is never followed through a symlink. Media/Movies
  and Media/TV are created before Radarr and Sonarr use them. The phone password is capped at 256
  bytes, and a damaged state.json no longer stops the app.
- Downloads Keeper's description now says that port 9092 is plain HTTP, to be used over Tailscale.

## 1.1.0

- New app: Downloads Keeper 1.0.0. Keeps the Umbrel Downloads folder sorted for Radarr, Sonarr and
  Jellyfin, with Recyclarr and a Transmission login for phone apps on port 9092. Its image is built
  by [kshanxs/downloads-keeper](https://github.com/kshanxs/downloads-keeper) and pinned by digest.
- Apps can ship an `exports.sh`: Downloads Keeper's reads the Radarr, Sonarr and Prowlarr API keys on
  the host so they need no setup.

## 1.0.0

First release of kshanx's App, a community app store for umbrelOS by kshanxs.

- Apps: GP Sync 1.0.0, 9Router, CLIProxyAPI
- Every hour the store checks each app's upstream image (Docker Hub or ghcr.io) and updates
  itself: version, image (pinned by digest) and release notes
- Every change is validated before it lands
