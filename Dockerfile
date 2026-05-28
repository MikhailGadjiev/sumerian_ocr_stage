FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    fonts-noto \
    && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml .
COPY gradio_demo_fixed.py .
COPY CER.py .
COPY dataset ./dataset
COPY README.md .


RUN pip install --no-cache-dir uv && \
    uv pip install --system \
    gradio \
    ultralytics \
    scikit-learn \
    opencv-python \
    pillow \
    pyyaml \
    numpy && \
    uv pip install --system torch torchvision \
    --index-url https://download.pytorch.org/whl/cpu

EXPOSE 7863

CMD ["python", "gradio_demo_fixed.py", "--model", "/weights/best.pt", "--font", "/usr/share/fonts/truetype/noto/NotoSansCuneiform-Regular.ttf", "--host", "0.0.0.0", "--port", "7863"]
