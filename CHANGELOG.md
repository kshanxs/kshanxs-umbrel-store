# Changelog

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
