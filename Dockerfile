FROM oven/bun:1.3.1-slim

WORKDIR /app

# Copy package files for dependency install
COPY package.json bun.lock ./

# Install production dependencies only
RUN bun install --frozen-lockfile --production

# Copy pre-built dist
COPY dist/ ./dist/

# Expose port
EXPOSE 8080

# Environment for HTTP transport
ENV MCP_TRANSPORT=http
ENV MCP_HTTP_HOST=0.0.0.0
ENV MCP_HTTP_PORT=8080

CMD ["bun", "run", "dist/index.js"]
