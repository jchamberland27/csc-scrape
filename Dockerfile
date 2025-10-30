# Use Python 3.11 slim image for smaller size
FROM python:3.11-slim

# Install cron
RUN apt-get update && apt-get install -y cron && rm -rf /var/lib/apt/lists/*

# Set working directory in container
WORKDIR /app

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

# Create non-root user for security
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Copy requirements first for better Docker layer caching
COPY requirements.txt .

# Install Python dependencies (if any)
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY app/ .

# Create cron job file
# Run the Python script daily at 9:00 AM
RUN echo "0 9 * * * appuser cd /app && python main.py >> /var/log/cron.log 2>&1" > /etc/cron.d/hello-world-cron

# Give execution rights on the cron job
RUN chmod 0644 /etc/cron.d/hello-world-cron

# Apply cron job
RUN crontab /etc/cron.d/hello-world-cron

# Create the log file to be able to run tail
RUN touch /var/log/cron.log

# Change ownership of the app directory and log file
RUN chown -R appuser:appuser /app
RUN chown appuser:appuser /var/log/cron.log

# Create a startup script that runs cron and keeps the container alive
RUN echo '#!/bin/bash\nservice cron start\necho "Cron service started. Hello World script will run daily at 9:00 AM."\necho "To test immediately, run: python /app/main.py"\ntail -f /var/log/cron.log' > /start.sh
RUN chmod +x /start.sh

# Health check to ensure cron is running
HEALTHCHECK --interval=60s --timeout=10s --start-period=5s --retries=3 \
    CMD service cron status || exit 1

# Run the startup script
CMD ["/start.sh"]