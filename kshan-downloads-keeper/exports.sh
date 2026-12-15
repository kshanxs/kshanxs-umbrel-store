# Downloads Keeper reads the API keys of Radarr, Sonarr and Prowlarr from their own config.xml (as
# Umbrel's Prowlarr app does), so they need no setup. Umbrel sources this file on the host, with
# `set -euo pipefail`, when the app starts: nothing here may fail, and names are prefixed so they
# cannot clash with the app script's own.
for _dk_app in radarr sonarr prowlarr; do
  _dk_key="$(sed -n 's:.*<ApiKey>\([^<]*\)</ApiKey>.*:\1:p' "${UMBREL_ROOT}/app-data/${_dk_app}/data/config/config.xml" 2>/dev/null | head -n 1 || true)"
  export "APP_KSHAN_DOWNLOADS_KEEPER_${_dk_app^^}_KEY=${_dk_key}"
done

# qBittorrent is optional: without it the keeper skips its checks.
export APP_KSHAN_DOWNLOADS_KEEPER_QBIT_URL=""
_dk_installed="$("${UMBREL_ROOT}/scripts/app" ls-installed 2>/dev/null || true)"
if grep --quiet --line-regexp 'qbittorrent' <<< "${_dk_installed}"; then
  export APP_KSHAN_DOWNLOADS_KEEPER_QBIT_URL="http://qbittorrent_server_1:8080"
fi
unset _dk_app _dk_key _dk_installed
