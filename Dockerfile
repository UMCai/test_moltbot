FROM python:3.12-slim

# Minimal Dockerfile for running project code in an isolated container
WORKDIR /app

# Copy requirements and install
COPY requirements.txt /app/
RUN python -m pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy project
COPY . /app

# Default command: run the scraper (override at runtime)
CMD ["python", "scrape_trending.py"]
