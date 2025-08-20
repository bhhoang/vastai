FROM vastai/pytorch:cuda-12.4.1-auto

WORKDIR /workspace

RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    torchvision \
    numpy \
    Pillow \
    matplotlib \
    tqdm \
    scikit-image \
    scikit-learn

RUN wget -O /workspace/Dataset.zip https://osf.io/download/69nr8/ && \
    cd /workspace && \
    unzip -q Dataset.zip && \
    rm Dataset.zip && \
    echo "Dataset extracted successfully" && \
    ls -la /workspace/

ENV PYTHONUNBUFFERED=1
ENV CUDA_VISIBLE_DEVICES=0

RUN echo '#!/bin/bash\necho "Environment ready for PyTorch with dataset"\necho "Dataset contents:"\nls -la /workspace/\necho "Available in Jupyter at /workspace/"' > /workspace/startup.sh && \
    chmod +x /workspace/startup.sh
