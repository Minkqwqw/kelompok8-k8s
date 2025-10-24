# 1. Base image
FROM python:3.9-slim

# 2. Set working directory
WORKDIR /app

# 3. Copy requirements dan install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copy sisa source code
COPY . .

# 5. Expose port yang dipakai Flask
EXPOSE 5000

# 6. Perintah untuk menjalankan aplikasi
CMD ["python", "app.py"]