FROM python:3.11-slim

# تثبيت المكتبات الأساسية اللي Chromium و xvfb محتاجينها
RUN apt-get update && apt-get install -y \
    libatomic1 \
    libnss3 \
    libnspr4 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libdrm2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxrandr2 \
    libgbm1 \
    libasound2 \
    libpango-1.0-0 \
    libcairo2 \
    libxshmfence1 \
    libx11-xcb1 \
    xvfb \
    xauth \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

RUN playwright install chromium

COPY . .

# تشغيل البوت عبر xvfb-run عشان المتصفح يبقى مرئي (يخلي Cloudflare Turnstile يشتغل)
CMD ["xvfb-run", "-a", "-s", "-screen 0 1920x1080x24", "python", "main.py"]
