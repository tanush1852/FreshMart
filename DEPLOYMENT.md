# DEPLOYMENT.md

## FreshMart Deployment Guide

This document outlines the steps required to deploy the FreshMart application.

### Prerequisites

*   Node.js (v18 or higher) and npm installed on your deployment environment.
*   Access to a suitable hosting platform (e.g., Vercel, AWS, Google Cloud, Azure).
*   Environment variables configured for both the frontend and backend (see Configuration).
*   A Git repository containing the FreshMart source code.

### Deployment Steps

#### 1. Clone the Repository

Clone the FreshMart repository to your deployment environment:

```bash
git clone <repository_url>
cd FreshMart-main
```

#### 2. Backend Deployment

##### 2.1. Install Dependencies

Navigate to the `backend` directory and install the required npm packages:

```bash
cd backend
npm install
```

##### 2.2. Configure Environment Variables

The backend likely requires environment variables for database connections, API keys, etc. Create a `.env` file in the `backend` directory or configure environment variables directly on your hosting platform.  Refer to the backend documentation or codebase for specific variable names and values.

##### 2.3. Deploy to Hosting Platform

The backend contains a `vercel.json` file, suggesting a deployment to Vercel is possible.  If deploying to Vercel, simply link your Vercel account to your Git repository and Vercel will handle the deployment process automatically based on the `vercel.json` configuration.

For other hosting platforms (AWS, Google Cloud, Azure), follow their respective deployment procedures for Node.js applications.  This typically involves creating a server instance, configuring networking, and deploying the application code.

##### 2.4. Database Setup (if applicable)

If the backend requires a database, ensure that the database is properly configured and accessible from the deployment environment. This may involve creating a database instance, configuring user credentials, and setting up network access rules.

#### 3. Frontend Deployment

##### 3.1. Install Dependencies

Navigate to the `frontend` directory and install the required npm packages:

```bash
cd ../frontend
npm install
```

##### 3.2. Configure Environment Variables

The frontend may require environment variables for API endpoints, authentication keys, etc. Configure these variables in the `.env` file in the `frontend` directory or directly on your hosting platform.  Ensure that the `VITE_` prefix is used for variables to be accessible during the build process.

##### 3.3. Build the Application

Build the production-ready frontend application:

```bash
npm run build
```

This will create a `dist` directory (or similar) containing the static assets for your application.

##### 3.4. Deploy to Hosting Platform

The frontend also includes a `vercel.json`, making Vercel a suitable option. Deploy the `dist` directory to your chosen hosting platform. This typically involves configuring the platform to serve the static files from the `dist` directory.

##### 3.5. Configure Routing

Ensure that the frontend application is properly configured to route requests to the backend API. This may involve setting up proxy rules or configuring the frontend application to use the correct API endpoint.

#### 4. Verification

After deployment, verify that the application is functioning correctly by accessing it through a web browser. Test key features and functionality to ensure that everything is working as expected.

### Configuration

Both the frontend and backend require environment variables for proper operation.  Consult the respective `README.md` files and source code for a complete list of required variables.

Example `.env` files:

**backend/.env:**

```
PORT=3001
DATABASE_URL=mongodb://<user>:<password>@<host>:<port>/<database>
JWT_SECRET=your_secret_key
```

**frontend/.env:**

```
VITE_API_BASE_URL=http://localhost:3001
```

### Troubleshooting

*   **Application not accessible:** Check network configurations, firewall rules, and DNS settings.
*   **API requests failing:** Verify API endpoints, authentication credentials, and CORS settings.
*   **Frontend not rendering correctly:** Clear browser cache, check for JavaScript errors, and ensure that static assets are being served correctly.
*   **Backend errors:** Check server logs for error messages and consult the backend documentation for troubleshooting steps.

### Continuous Integration/Continuous Deployment (CI/CD)

Consider setting up a CI/CD pipeline to automate the deployment process. This can be achieved using tools such as GitHub Actions, GitLab CI, or Jenkins. The pipeline should automatically build and deploy the application whenever changes are pushed to the Git repository.