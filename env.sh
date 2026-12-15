export PATH=/root/.conda/envs/swe/bin:$PATH
export VLLM_LOGGING_LEVEL=ERROR HF_HUB_OFFLINE=1 OMP_NUM_THREADS=4 CUDA_VISIBLE_DEVICES=0,1 PYTHONDONTWRITEBYTECODE=1
export LD_LIBRARY_PATH=/root/.conda/envs/swe/lib/python3.11/site-packages/nvidia/cuda_runtime/lib:${LD_LIBRARY_PATH:-}
