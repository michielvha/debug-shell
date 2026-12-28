#!/usr/bin/env bash
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
chart=deployments/helm/debug-shell

for profile in moderate enhanced maximum; do
  helm template debug-shell "$chart" -f "$chart/values-$profile.yaml" > /dev/null
done

for mode in pod deployment daemonset; do
  helm template debug-shell "$chart" --set "deploymentMode=$mode" > /dev/null
done
