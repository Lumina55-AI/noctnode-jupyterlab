FROM ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2

RUN python -m venv /opt/jupyter \
 && /opt/jupyter/bin/pip install --no-cache-dir \
      jupyterlab==4.7.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 scikit-learn==1.10.0 \
 && /opt/jupyter/bin/pip check

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-jupyterlab"
