#!/usr/bin/env bash
set -euo pipefail

ZARR_PATH="data/human_lymph_node.zarr"
CONFIG_PATH="config/metadata.yaml"
CRATE_OUT="output/demo_crate"

echo "=== [1/3] Preparing 10x Visium SpatialData (.zarr) ==="
python scripts/datadowland --out-zarr "${ZARR_PATH}"

echo "=== [2/3] Packaging RO-Crate ==="
rm -rf "${CRATE_OUT}"
python scripts/spade3_pack \
  --zarr "${ZARR_PATH}" \
  --meta "${CONFIG_PATH}" \
  --out "${CRATE_OUT}"

echo "=== [3/3] Validating RO-Crate ==="
rocrate-validator validate "${CRATE_OUT}"

echo "=== Demo completed successfully: ${CRATE_OUT} ==="


