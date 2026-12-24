#!/usr/bin/env bash
set -euo pipefail

sha=${1:-}
base="$HOME/.local/share/cicd-workshop-api"

if [[ ! "$sha" =~ ^[0-9a-f]{40}$ ]]; then
  echo "Uso: bash scripts/deploy-local.sh <SHA completo>" >&2
  exit 1
fi

release="$base/releases/$sha"
if [[ ! -f "$release/Workshop.Api.dll" ]]; then
  echo "No hay una API instalada para el SHA $sha" >&2
  exit 1
fi

previous=$(readlink -e "$base/current")

restart_and_check() {
  systemctl --user restart workshop-api &&
    curl -fsS --retry 5 --retry-connrefused --retry-delay 1 --max-time 2 \
      http://127.0.0.1:5081/api/tasks
}

ln -sfnT "$release" "$base/current"

if restart_and_check && [[ "${SIMULAR_FALLO:-0}" != 1 ]]; then
  printf '\nRelease activa: %s\n' "$sha"
  exit 0
fi

printf '\nFalló la activación de %s. Restaurando %s…\n' \
  "$sha" "${previous##*/}" >&2

if ln -sfnT "$previous" "$base/current" && restart_and_check; then
  printf '\nRollback completado. La nueva release no quedó activa.\n' >&2
else
  printf '\nFalló el rollback. Revisa el estado y los logs del servicio.\n' >&2
fi

exit 1
