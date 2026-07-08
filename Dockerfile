FROM node:20-alpine

WORKDIR /app

COPY backend/package*.json ./backend/
RUN cd backend && npm ci --omit=dev

COPY tunicarbo-frontend/package*.json ./tunicarbo-frontend/
RUN cd tunicarbo-frontend && npm ci --omit=dev

COPY backend/ ./backend/
COPY tunicarbo-frontend/ ./tunicarbo-frontend/

RUN cd tunicarbo-frontend && npm run build

EXPOSE 3000

CMD ["node", "backend/src/index.js"]