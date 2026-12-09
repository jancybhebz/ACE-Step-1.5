FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    DEBIAN_FRONTEND=noninteractive \
    TORCHAUDIO_USE_TORCHCODEC=0

# Install audio & build system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    libsndfile1 \
    build-essential \
    ffmpeg \
    libavcodec-dev \
    libavformat-dev \
    libavutil-dev \
    libswresample-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Clone ACE-Step 1.5
RUN git clone https://github.com/jancybhebz/ACE-Step-1.5 .

# Install uv for fast dependency resolution
RUN pip install --no-cache-dir uv

# Install CPU-only PyTorch first, then remaining project packages
RUN uv venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
RUN uv pip install torch torchvision torchaudio --index-url https://pytorch.org && \
    uv sync --inexact

EXPOSE 7860

CMD ["acestep"]
