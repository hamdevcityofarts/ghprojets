FROM node:lts-alpine AS build
WORKDIR /app
COPY grand_hotel-backend/package*.json ./
RUN npm install --omit=dev
COPY grand_hotel-backend/ .

FROM node:lts-slim
WORKDIR /app
COPY --from=build /app .
EXPOSE 5000
CMD ["npm", "start"]
