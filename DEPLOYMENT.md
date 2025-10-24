DEPLOYMENT.md
# FreshMart Deployment Guide

This guide outlines the steps required to deploy the FreshMart application.

## Prerequisites

*   Node.js and npm installed on your deployment server.
*   A Git client for cloning the repository.
*   Environment variables configured appropriately (see Configuration).
*   (Optional) Vercel CLI installed for Vercel deployments.

## Deployment Steps

### 1. Clone the Repository

Clone the FreshMart repository from your Git provider:

```bash
git clone <repository_url>
cd FreshMart-main
```

### 2. Backend Deployment

#### 2.1 Install Dependencies

Navigate to the backend directory and install the necessary dependencies:

```bash
cd backend
npm install
```

#### 2.2 Configuration

Configure the backend by setting the necessary environment variables.  These may include database connection strings, API keys, and other sensitive information.  Create a `.env` file or configure environment variables directly on your deployment platform. The specific variables needed depend on the application logic.

#### 2.3 Start the Backend Server

Start the backend server using npm:

```bash
npm start
```

Alternatively, you can use a process manager like PM2 for production deployments:

```bash
npm install -g pm2
pm2 start app.js
```

#### 2.4 Vercel Deployment (Optional)

If deploying to Vercel, the `vercel.json` file in the `backend` directory contains the configuration.  Run the following commands:

```bash
vercel
```

Follow the prompts to link your project and deploy.

### 3. Frontend Deployment

#### 3.1 Install Dependencies

Navigate to the frontend directory and install the necessary dependencies:

```bash
cd ../frontend
npm install
```

#### 3.2 Configuration

Configure the frontend by setting the necessary environment variables. This is typically done by modifying the `.env` file in the `frontend` directory.  Environment variables might include API endpoints and other configuration settings.

#### 3.3 Build the Frontend

Build the frontend application for production:

```bash
npm run build
```

This will create a `dist` directory (or similar) containing the production-ready files.

#### 3.4 Serve the Frontend

Serve the built frontend files using a static file server like `serve` or Nginx.

Using `serve`:

```bash
npm install -g serve
serve dist
```

Alternatively, you can configure Nginx to serve the files from the `dist` directory.

#### 3.5 Vercel Deployment (Optional)

If deploying to Vercel, the `vercel.json` file in the `frontend` directory contains the configuration.  Run the following commands:

```bash
vercel
```

Follow the prompts to link your project and deploy.

### 4. Environment Variables

The following environment variables are likely required.  Consult the backend and frontend code for a complete list:

*   **Backend:**
    *   `DATABASE_URL`:  The connection string for the database.
    *   `PORT`: The port the backend server will listen on (e.g., `3001`).
    *   `JWT_SECRET`: Secret key for JWT authentication.
*   **Frontend:**
    *   `REACT_APP_API_BASE_URL`: The URL of the backend API.

### 5. Post-Deployment Steps

*   Verify that both the frontend and backend are running correctly.
*   Monitor the application for any errors or performance issues.
*   Configure logging and monitoring tools as needed.
*   Set up automated deployments using CI/CD pipelines for future updates.

### 6. Troubleshooting

*   **Dependencies Installation Errors:** Ensure you have the correct version of Node.js and npm installed. Check for any conflicting dependencies.
*   **Backend Server Not Starting:** Check the port configuration and ensure no other application is using the same port.
*   **Frontend Not Displaying Correctly:** Verify the build process completed successfully and that the static files are being served correctly. Check the browser's developer console for any JavaScript errors.
*   **API Requests Failing:** Ensure the `REACT_APP_API_BASE_URL` is correctly configured and that the backend server is running and accessible.

### 7. CI/CD Integration

For automated deployments, consider integrating with a CI/CD pipeline using tools like GitHub Actions, GitLab CI, or Jenkins. This will automate the build, test, and deployment process whenever changes are pushed to the repository.