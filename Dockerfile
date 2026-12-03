FROM node:22-slim AS builder

WORKDIR /app
RUN npm install -g pnpm@10

COPY . .
RUN pnpm install --no-frozen-lockfile
RUN pnpm --filter @workspace/api-server run build
RUN PORT=3000 pnpm --filter @workspace/rafiq-ai run build

FROM node:22-slim AS runner

WORKDIR /app
ENV NODE_ENV=production

COPY --from=builder /app/artifacts/api-server/dist ./artifacts/api-server/dist
COPY --from=builder /app/artifacts/api-server/src/data ./artifacts/api-server/src/data
COPY --from=builder /app/artifacts/rafiq-ai/dist/public ./artifacts/rafiq-ai/dist/public

CMD ["sh", "-c", "PORT=${PORT:-3001} node artifacts/api-server/dist/index.mjs"]
