# Use official lightweight Python image
FROM python:3.11-slim

# Set working directory inside container
WORKDIR /app

# Copy dependency list first (layer caching best practice)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy app source
COPY app.py .

# Expose the port the app runs on
EXPOSE 8080

# Run the app
CMD ["python", "app.py"]