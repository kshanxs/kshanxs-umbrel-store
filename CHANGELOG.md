# Changelog

## 1.1.6

- Downloads Keeper 1.0.7: movies and shows added in qBittorrent with the radarr or tv-sonarr category are
  imported into the library, and the keeper creates both categories in qBittorrent.

## 1.1.5

- Downloads Keeper 1.0.6: one page with a live, interactive flowchart, and qBittorrent movies and shows
  added without a category are listed under Needs you instead of going unnoticed.

## 1.1.4

- Downloads Keeper 1.0.5: the page is four tabs, each about one screen, and the new keeper command
  (with an MCP server) lets you or an agent see what needs you, run, retry or dismiss, and save a key.

## 1.1.3

- Downloads Keeper 1.0.4, built on 1.0.3: a page that explains itself. It shows how the apps connect
  and whether each answers, what needs you with why and where to fix it, and recent activity in plain
  sentences. On a phone Needs you comes first and the apps fold into a short list. An entry under Needs
  you clears once its torrent has left Transmission or its download is gone.

## 1.1.2

- Downloads Keeper 1.0.3, with fixes from reviews of 1.0.1 and 1.0.2 (1.0.2 was never offered here).
  A slow Radarr or Sonarr import is asked for once and checked every minute instead of holding up the
  keeper. A download is never moved while it is being imported, and one whose import failed stays in
  Downloads. Folders holding a torrent's files are left alone at any depth. One failing app, torrent or
  download no longer stops the rest, and the report keeps its own hour. Media/Movies and Media/TV are
  made on every run. Symlinks are never followed, large same-name files are no longer read in full, the
  phone password limit is stated in bytes, and DRY_RUN keeps no state.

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
