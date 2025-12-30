FROM node:20-bullseye

# Install Chromium dependencies required by puppeteer/whatsapp-web.js
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      libatk1.0-0 \
      libatk-bridge2.0-0 \
      libdrm2 \
      libxcomposite1 \
      libxrandr2 \
      libxss1 \
      libasound2 \
      libxshmfence1 \
      libgtk-3-0 \
      libnss3 \
      libgbm1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY . .

# Persist WhatsApp session credentials across container restarts
VOLUME ["/app/.wwebjs_auth"]

CMD ["npm", "start"]
