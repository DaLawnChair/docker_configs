FROM ubuntu:jammy

# ======================================================================================
# Environment Setup
RUN apt-get update && apt-get install -y --no-install-recommends \
    locales \
    curl \
    ca-certificates \
    build-essential \
    gcc \
    g++ \
    python3 \
    python3-venv \
 && locale-gen en_US en_US.UTF-8 \
 && update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 \
 && rm -rf /var/lib/apt/lists/*

# Install uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# Make sure uv is on PATH for all later RUNs
ENV PATH="/root/.local/bin:${PATH}"

# # Create venv with uv
RUN uv venv project_env
ENV VIRTUAL_ENV=project_env
ENV PATH="$VIRTUAL_ENV:${PATH}"


# Install packages into that venv
RUN . project_env/bin/activate 
RUN uv pip install torch


# ======================================================================================
# Finish 
CMD ["/bin/bash"]
