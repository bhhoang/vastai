FROM vastai/pytorch:cuda-12.4.1-auto

# Set working directory (typically where Jupyter notebooks run)
WORKDIR /workspace

# Update package lists and install system dependencies
RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Install Python packages for your imports
RUN pip install --no-cache-dir \
    torchvision \
    numpy \
    Pillow \
    matplotlib \
    tqdm \
    scikit-image \
    scikit-learn \
    jupyter \
    ipywidgets

# Download and extract the dataset in the workspace directory
# This ensures it's accessible from Jupyter notebooks
RUN wget -O /workspace/Dataset.zip https://osf.io/download/69nr8/ && \
    cd /workspace && \
    unzip Dataset.zip && \
    rm Dataset.zip && \
    ls -la /workspace

# Set environment variables for better performance
ENV PYTHONUNBUFFERED=1
ENV CUDA_VISIBLE_DEVICES=0

# Expose Jupyter port
EXPOSE 8888

# Set up Jupyter configuration
RUN jupyter notebook --generate-config && \
    echo "c.NotebookApp.ip = '0.0.0.0'" >> ~/.jupyter/jupyter_notebook_config.py && \
    echo "c.NotebookApp.port = 8888" >> ~/.jupyter/jupyter_notebook_config.py && \
    echo "c.NotebookApp.open_browser = False" >> ~/.jupyter/jupyter_notebook_config.py && \
    echo "c.NotebookApp.allow_root = True" >> ~/.jupyter/jupyter_notebook_config.py

# Default command to start Jupyter
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
