# Use Node.js 22 as the base image
FROM node:22-alpine

# Update Alpine OS packages
RUN apk upgrade --no-cache

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install production dependencies
RUN npm ci --omit=dev

# Copy application source code
COPY . .

# Remove npm and npx from the runtime image
RUN rm -rf /usr/local/lib/node_modules/npm \
    /usr/local/bin/npm \
    /usr/local/bin/npx

# Application listens on port 4100
EXPOSE 4100

# Start the application directly with Node.js
CMD ["node", "server.js"]
