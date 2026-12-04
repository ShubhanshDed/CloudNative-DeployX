
# Use Node.js 22 as the base image
FROM node:22-alpine


# Update Alpine OS packages
RUN apk upgrade --no-cache

# Update npm to a compatible version
RUN npm install --global npm@11.21.3

# Set working directory inside the container
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install production dependencies
RUN npm install --omit=dev

# Copy application source code
COPY . .

# Application listens on port 4100
EXPOSE 4100

# Start the application
CMD ["npm", "start"]
