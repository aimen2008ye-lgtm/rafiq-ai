# Production Multi-Stage Dockerfile for Rafiq AI (Backend + Frontend)
FROM node:22-alpine AS builder

WORKDIR /app
RUN corepack enable

# Copy workspace manifests first for optimal layer caching
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml tsconfig.base.json tsconfig.json ./
COPY lib ./lib
COPY artifacts/api-server/package.json ./artifacts/api-server/
COPY artifacts/rafiq-ai/package.json ./artifacts/rafiq-ai/

# Install workspace dependencies
RUN pnpm install --frozen-lockfile || pnpm install

# Copy source code
COPY artifacts/api-server ./artifacts/api-server
COPY artifacts/rafiq-ai ./artifacts/rafiq-ai

# Build API server and React PWA frontend
RUN pnpm --filter @workspace/api-server run build
RUN pnpm --filter @workspace/rafiq-ai run build

# --- Production Runtime ---
FROM node:22-alpine AS runner

WORKDIR /app
ENV NODE_ENV=production
ENV PORT=3001

# Copy built bundles and required static assets
COPY --from=builder /app/artifacts/api-server/dist ./artifacts/api-server/dist
COPY --from=builder /app/artifacts/api-server/src/data ./artifacts/api-server/src/data
COPY --from=builder /app/artifacts/rafiq-ai/dist/public ./artifacts/rafiq-ai/dist/public

EXPOSE 3001

CMD ["node", "artifacts/api-server/dist/index.mjs"]
