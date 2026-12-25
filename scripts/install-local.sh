#!/usr/bin/env bash
set -euo pipefail

zip=${1:-}
base="$HOME/.local/share/cicd-workshop-api"
script_dir=$(dirname -- "${BASH_SOURCE[0]}")

if [[ ! -f "$zip" ]]; then
  echo "Uso: bash scripts/install-local.sh <ruta-al-zip>" >&2
  exit 1
fi

if ! sha=$(unzip -p "$zip" commit.txt 2>/dev/null); then
  echo "No pude leer commit.txt: revisa que sea un ZIP del workflow." >&2
  exit 1
fi

if [[ ! "$sha" =~ ^[0-9a-f]{40}$ ]]; then
  echo "El SHA de commit.txt no tiene el formato esperado." >&2
  exit 1
fi

releases="$base/releases"
release="$releases/$sha"
mkdir -p -- "$releases"

if [[ ! -d "$release" ]]; then
  # Extraemos aparte para no dejar una release a medio instalar.
  tmp=$(mktemp -d "$releases/.install-XXXXXX")
  trap 'rm -rf -- "$tmp"' EXIT

  unzip -q "$zip" -d "$tmp"

  if [[ ! -f "$tmp/Workshop.Api.dll" ]]; then
    echo "El ZIP no contiene Workshop.Api.dll." >&2
    exit 1
  fi

  mv -T -- "$tmp" "$release"
else
  echo "La release $sha ya está instalada; reutilizando sus archivos."
fi

bash "$script_dir/deploy-local.sh" "$sha"
