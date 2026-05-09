# Learning Dockerfile: build a small Node image, run as non-root, expose one port.
FROM node:20-alpine AS deps
WORKDIR /app
COPY app/package.json ./
RUN npm install --omit=dev

FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
RUN addgroup -g 1001 -S nodejs && adduser -S nodejs -u 1001 -G nodejs
COPY --from=deps /app/node_modules ./node_modules
COPY app/ ./
USER nodejs
EXPOSE 3000
CMD ["node", "server.js"]
