# ----- Build stage -----
FROM node:20-alpine AS build
WORKDIR /app

# Install deps (leverages layer caching)
COPY package*.json ./
RUN npm install --no-audit --no-fund

# Copy source and build static site
COPY . .
RUN npm run build

# ----- Runtime stage -----
FROM nginx:1.27-alpine AS runtime

# Replace default nginx config with ours
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy static output from builder
COPY --from=build /app/dist /usr/share/nginx/html

# Fly.io listens on 8080 by default
EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
