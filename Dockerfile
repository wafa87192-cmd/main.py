FROM python:3.12-slim

# 1. تثبيت مكتبات النظام اللي Chromium محتاجها
RUN apt-get update && apt-get install -y --no-install-recommends \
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
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# 2. نسخ وتثبيت متطلبات بايثون
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 3. أهم خطوة: تثبيت Chromium في مسار ثابت ومحدد
# Railway بيدور على المتصفح في /root/.cache/ms-playwright
# فبنثبته هناك وبنثبت المتغير عشان نضمن إن الـ runtime بيدور في نفس المكان
ENV PLAYWRIGHT_BROWSERS_PATH=/root/.cache/ms-playwright
RUN mkdir -p /root/.cache/ms-playwright
RUN python -m patchright install --with-deps chromium

# 4. نسخ الكود
COPY . .

CMD ["python", "main.py"]
