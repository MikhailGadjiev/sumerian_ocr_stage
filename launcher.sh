#!/bin/bash

cd "$(dirname "$0")"

python3 -m venv venv
source venv/bin/activate

pip install -r requirements.txt

python3 gradio_demo_fixed.py \
  --model "$(pwd)/weights/best.pt" \
  --port 7863
