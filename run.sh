#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p cache results
for m in Qwen3-30B-A3B Qwen3-32B; do test -f "../models/$m/model.safetensors.index.json"; done
if [ -n "$(nvidia-smi --query-compute-apps=pid --format=csv,noheader)" ]; then echo 'GPU busy'; exit 2; fi
docker run --rm -i --network none --gpus '"device=0,1"' --device /dev/nvidia0 --device /dev/nvidia1 --device /dev/nvidiactl --device /dev/nvidia-uvm --user "$(id -u):$(id -g)" --shm-size 2g --cpuset-cpus=0-7 \
 -v "$PWD:/work" -w /work -v "$(realpath ../models/Qwen3-30B-A3B):/models/moe:ro" -v "$(realpath ../models/Qwen3-32B):/models/dense:ro" \
 -e USER=wly -e HOME=/work/cache -e TMPDIR=/work/cache -e OMP_NUM_THREADS=4 -e HF_HUB_OFFLINE=1 -e PYTHONDONTWRITEBYTECODE=1 -e VLLM_LOGGING_LEVEL=ERROR --entrypoint python3 vllm/vllm-openai:v0.11.2 -u "$@"
