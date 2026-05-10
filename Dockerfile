# Express app lives in app/ — listens on 3000 (see server.js).
FROM node:20-alpine
WORKDIR /app

COPY app/package.json ./
RUN npm install --omit=dev

COPY app/ ./
ENV NODE_ENV=production
EXPOSE 3000
CMD ["node", "server.js"]
