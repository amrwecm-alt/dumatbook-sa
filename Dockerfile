FROM node:22-alpine
WORKDIR /app
COPY dumatbook-bundle.tar.gz /tmp/dumatbook-bundle.tar.gz
RUN tar -xzf /tmp/dumatbook-bundle.tar.gz -C /app && rm -f /tmp/dumatbook-bundle.tar.gz

WORKDIR /app/web
RUN rm -f package-lock.json && npm install && npm run build

WORKDIR /app/backend
RUN rm -f package-lock.json && npm install --omit=dev

ENV NODE_ENV=production
ENV PORT=8080
EXPOSE 8080
CMD ["node", "src/server.js"]
