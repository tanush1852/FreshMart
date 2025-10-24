dockerfile
# Use a multi-stage build to optimize image size

# Stage 1: Build the frontend
FROM node:18-alpine AS frontend-builder

WORKDIR /app/frontend

COPY FreshMart-main/frontend/package*.json ./
RUN npm install

COPY FreshMart-main/frontend .

RUN npm run build

# Stage 2: Build the backend
FROM node:18-alpine AS backend-builder

WORKDIR /app/backend

COPY FreshMart-main/backend/package*.json ./
RUN npm install

COPY FreshMart-main/backend .

# Stage 3: Create the final image
FROM node:18-alpine

WORKDIR /app

# Copy the built frontend from the frontend-builder stage
COPY --from=frontend-builder /app/frontend/dist ./public

# Copy the backend from the backend-builder stage
COPY --from=backend-builder /app/backend .

# Expose the port the app runs on (adjust as needed)
EXPOSE 3000

# Set environment variables (adjust as needed)
ENV NODE_ENV production

# Start the server
CMD ["node", "app.js"]
```