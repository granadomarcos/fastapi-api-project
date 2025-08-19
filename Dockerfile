FROM python:3.11-slim

WORKDIR /app

# Copies the file dependencies and install requirements
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copies the applicatons files
COPY . .

# Exposes port 8000
EXPOSE 8000

# Defines src as the basepath for the application
ENV PYTHONPATH=src

# Run the script that initializes the application
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]
