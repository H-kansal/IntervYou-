FROM node:18-slim


RUN apt-get update && apt-get install -y \
    chromium \
    fonts-ipafont-gothic \
    fonts-wqy-zenhei \
    fonts-thai-tlwg \
    fonts-kacst \
    fonts-freefont-ttf \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app


COPY package*.json ./


RUN npm ci --only=production


COPY . .


EXPOSE 3000


ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=false

CMD ["node", "server.js"]
