# Stage 1: Build Angular Application
FROM node:22-alpine AS build-stage

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build -- --configuration production


# Stage 2: Serve Angular Application with Nginx
FROM nginx:alpine

COPY --from=build-stage /app/dist/atelier-angular /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]