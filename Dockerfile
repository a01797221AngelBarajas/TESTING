# =========================================================
# 1️⃣ Base image
# =========================================================
FROM python:3.10-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# =========================================================
# 2️⃣ Working directory inside the container
# =========================================================
WORKDIR /app

# =========================================================
# 3️⃣ Copy dependency files first for better caching
# =========================================================
COPY requirements.txt .

# Install system packages + Python dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
        git curl build-essential \
    && pip install --upgrade pip setuptools wheel \
    && pip install --no-cache-dir -r requirements.txt \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# =========================================================
# 4️⃣ Copy your project files
# =========================================================
COPY . .

# =========================================================
# 5️⃣ Default command
# =========================================================
CMD ["bash"]
