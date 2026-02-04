FROM python:3.12-slim

# Dockerfile with Playwright support for JS-heavy scraping
ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /app

# Install system deps for Playwright
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl gnupg apt-transport-https libnss3 libx11-6 libx11-xcb1 libxcomposite1 libxdamage1 libxrandr2 libgbm1 libasound2 libcups2 libatk1.0-0 libpangocairo-1.0-0 libgtk-3-0 wget && \
    rm -rf /var/lib/apt/lists/*

# Copy requirements and install
COPY requirements.txt /app/
RUN python -m pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt playwright && \
    # install browsers
    python -m playwright install --with-deps

# Copy project
COPY . /app

# Default command: run the scraper (override at runtime)
CMD ["python", "scrape_trending.py"]
