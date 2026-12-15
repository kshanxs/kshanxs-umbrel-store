# Downloads Keeper (Umbrel app)

This folder is what Umbrel installs: `docker-compose.yml`, `umbrel-app.yml`, `exports.sh`, the icon and
a hook. The app itself (code, tests, Docker image and releases) lives in its own repo,
[kshanxs/downloads-keeper](https://github.com/kshanxs/downloads-keeper).

Downloads Keeper keeps your Umbrel **Downloads** folder sorted: movies go to Radarr and TV shows to
Sonarr, which file them for Jellyfin. It includes Recyclarr (TRaSH Guides profiles) and a login for
Transmission on port 9092 so phone apps can reach it.

Port 9092 is plain HTTP on every network the Umbrel is on, the home network included: the login crosses
the network unencrypted. Use it over Tailscale, which encrypts it, and never forward the port to the
internet. Umbrel's compose could bind the port to one address only, but the app would then fail to start
whenever that address (such as the Tailscale one) is not up yet, so the port stays on all interfaces.

- `exports.sh` reads the Radarr, Sonarr and Prowlarr API keys from their `config.xml` when the app
  starts, and tells the keeper whether qBittorrent is installed.
- `hooks/pre-start` makes the data folders owned by user 1000 before Docker would create them as root.
- Everything the app keeps is in `data/`: `state.json`, `api-keys.json`,
  `transmission-remote/htpasswd` and `recyclarr/`.

Made by kshanxs, [MIT license](LICENSE).
