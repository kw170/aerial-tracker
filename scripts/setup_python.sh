#!/usr/bin/env bash
set -euo pipefail
uv venv --python 3.12 .venv
source .venv/bin/activate
uv pip install --torch-backend=auto -r python/requirements.txt
python -c "import torch; print('CUDA available:', torch.cuda.is_available())"
