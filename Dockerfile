# Build stage
FROM node:18-alpine AS builder

WORKDIR /usr/src/app

# Install build dependencies for native modules
RUN apk add --no-cache \
    python3 \
    make \
    g++

# Copy package files
COPY package*.json ./

# Install all dependencies (including devDependencies for building)
RUN npm ci --only=production

# Production stage
FROM node:18-alpine

ARG SOURCE
ARG COMMIT_HASH
ARG COMMIT_ID
ARG BUILD_TIME
LABEL source=${SOURCE}
LABEL commit_hash=${COMMIT_HASH}
LABEL commit_id=${COMMIT_ID}
LABEL build_time=${BUILD_TIME}

WORKDIR /usr/src/app

ENV SERVER_HOST=0.0.0.0

# Copy only the necessary files from builder
COPY --from=builder /usr/src/app/node_modules ./node_modules

# Copy application files
COPY . ./

# Create non-root user for security
RUN addgroup -g 1001 -S appuser && \
    adduser -u 1001 -S appuser -G appuser && \
    chown -R appuser:appuser /usr/src/app

USER appuser

EXPOSE 8080
EXPOSE 8081
EXPOSE 8025

CMD [ "node", "app.js" ]