dockerfile
# Use a multi-stage build to optimize the final image size

# --- Stage 1: Build the frontend ---
FROM node:18-alpine AS frontend-builder

WORKDIR /app/frontend

# Copy frontend files
COPY FreshMart-main/frontend/package*.json ./
COPY FreshMart-main/frontend/.env ./

RUN npm install

COPY FreshMart-main/frontend ./

# Build the frontend for production
RUN npm run build

# --- Stage 2: Build the backend ---
FROM node:18-alpine AS backend-builder

WORKDIR /app/backend

# Copy backend files
COPY FreshMart-main/backend/package*.json ./

RUN npm install

COPY FreshMart-main/backend ./

# --- Stage 3: Create the final image ---
FROM node:18-alpine AS final

WORKDIR /app

# Copy the built frontend from the frontend-builder stage
COPY --from=frontend-builder /app/frontend/dist ./public

# Copy the backend from the backend-builder stage
COPY --from=backend-builder /app/backend ./

# Expose the port your backend is listening on.  Adjust as needed.
EXPOSE 5000

# Define the command to run your backend application. Adjust as needed.
CMD ["node", "app.js"]
```