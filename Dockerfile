# Use an official Python image with build tools
FROM python:3.11-slim

# Install Go and system dependencies
RUN apt-get update && \
    apt-get install -y wget git gcc expect && \
    wget https://go.dev/dl/go1.24.3.linux-amd64.tar.gz && \
    tar -C /usr/local -xzf go1.24.3.linux-amd64.tar.gz && \
    rm go1.24.3.linux-amd64.tar.gz

# Set Go environment variables
ENV PATH="/usr/local/go/bin:${PATH}"

WORKDIR /app

# Copy requirements and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the code
COPY . .

# Download Go dependencies
RUN go mod download

# Default command: run the Python automation script
CMD ["python", "test.py"]