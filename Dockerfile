# Use slim base image
FROM python:3.12-slim

# Create non-root user
RUN useradd --create-home --shell /bin/bash appuser

# Create app directory and set ownership
WORKDIR /app
COPY env_info.py /app/env_info.py
RUN chown -R appuser:appuser /app

# Switch to non-root user
USER appuser

# Ensure script is executable
RUN chmod +x /app/env_info.py

# Default command
CMD ["/app/env_info.py"]
