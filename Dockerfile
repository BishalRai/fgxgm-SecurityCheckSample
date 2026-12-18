FROM node:24.24.0-alpine3.25

RUN apk upgrade --no-cache

WORKDIR /app/server

COPY server/package*.json ./

RUN npm ci --omit=dev

COPY server/index.js ./
COPY public/ /app/public/

USER node

EXPOSE 8090

CMD ["node", "index.js"]
