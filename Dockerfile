FROM python:3.11-slim

WORKDIR /app

# Install required packages
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        git \
        build-essential \
        libffi-dev \
        libssl-dev \
        python3-dev \
        net-tools \
        iproute2 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Create non-root user
RUN useradd -m appuser

# Install FakeNOS
RUN pip install --no-cache-dir git+https://github.com/dmulyalin/fakenos

# Copy application files
COPY inventory.yaml /app/inventory.yaml
COPY main.py /app/main.py

# Set permissions
RUN chown -R appuser:appuser /app

# Switch to non-root user
USER appuser

EXPOSE 6000

# Add healthcheck
HEALTHCHECK --interval=30s --timeout=3s \
    CMD python -c "import socket; s=socket.socket(); s.connect(('localhost', 6000))" || exit 1

CMD ["python", "main.py"]
