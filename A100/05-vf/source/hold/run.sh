#!/bin/bash
set -eu -o pipefail
cd "$(dirname "$0")"
umask 077
case "$1" in 0|1) export GPU_INDEX="$1";; *) exit 2;; esac
test "$(cat /sys/module/nvidia/version)" = "550.90.07"
test "$(sha256sum /usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary | cut -d' ' -f1)" = 3fd6334429c3ce4aba26349716c5c4e59e5ddc00eb537d0ee2d916f3f94deb7b
export CUDA_DEVICE_ORDER=PCI_BUS_ID
export CUDA_VISIBLE_DEVICES="$(nvidia-smi -i "$GPU_INDEX" --query-gpu=uuid --format=csv,noheader)"
test "$(nvidia-smi -i "$CUDA_VISIBLE_DEVICES" --query-gpu=pci.bus_id --format=csv,noheader)" = "00000000:00:0$((8+GPU_INDEX)).0"
test -z "$(nvidia-smi -i "$CUDA_VISIBLE_DEVICES" --query-compute-apps=pid --format=csv,noheader)"
export MODEL=/data/wly/models/Qwen3-32B TMPDIR="$PWD/tmp" PYTHONNOUSERSITE=1 PYTHONDONTWRITEBYTECODE=1 TOKENIZERS_PARALLELISM=false OMP_NUM_THREADS=2 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True
mkdir "gpu$1"; cd "gpu$1"
env -i GPU_INDEX="$GPU_INDEX" HOME="$HOME" PATH="$PATH" LANG=C.UTF-8 TMPDIR="$TMPDIR" MODEL="$MODEL" CUDA_DEVICE_ORDER=PCI_BUS_ID CUDA_VISIBLE_DEVICES="$CUDA_VISIBLE_DEVICES" PYTHONNOUSERSITE=1 PYTHONDONTWRITEBYTECODE=1 TOKENIZERS_PARALLELISM=false OMP_NUM_THREADS=2 OPENBLAS_NUM_THREADS=1 HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True nsys profile --gpu-metrics-device="$GPU_INDEX" --gpu-metrics-set=ga100 --gpu-metrics-frequency=5000 --trace=cuda,nvtx --capture-range=cudaProfilerApi --capture-range-end=stop --sample=none --cpuctxsw=none --export=sqlite -o prefill /data/wly/envs/sgl/bin/python -u ../prefill.py "${2:-8}" "${3:-4096}" >capture.log 2>&1
test -s result.json
nvidia-smi -i "$CUDA_VISIBLE_DEVICES" -q >after.txt
sha256sum *.csv *.json *.sqlite *.nsys-rep *.bin ../reader.c ../prefill.py ../observe.cpp > SHA256SUMS
cat result.json; chmod 600 *
