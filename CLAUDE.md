# task-flow-manager Website

## Project Overview
A flexible task management web app designed for service-based businesses, allowing you to organize work by fields of activity, track task progress, and manage payment status in one places. Each HTML file is a standalone web page served via nginx.

## Structure
- `*.html` — website pages
- `assets/` — images and other static assets used by the HTML files
- `Dockerfile` — builds an nginx:alpine image, copies all HTML files and the assets folder into it
- `default.conf` — nginx configuration
- `test-locally.bat` — builds and runs the container locally for testing

## Adding a Web Page
Create a new `.html` file in the project root. It will be automatically picked up by the Dockerfile (`COPY *.html assets /usr/share/nginx/html/`).

## Testing Workflow - DO AFTER EVERY CHANGE
1. Run `powershell -Command "./test-locally.bat"` to build the Docker image and start the container on port 8083
2. Verify changes using the Playwright MCP (the site is served at `http://localhost:8083`)

## Build Details
- Base image: `nginx:1.29-alpine`
- Local port: `8083`
- `test-locally.bat` stops any running container before starting a fresh one
