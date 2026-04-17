FROM node:24.14.1-alpine3.23 AS base
RUN apk add --no-cache libc6-compat
WORKDIR /app

# Stage 1: Install all dependencies
FROM base AS deps
COPY package.json yarn.lock* package-lock.json* pnpm-lock.yaml* ./
RUN \
  if [ -f package-lock.json ]; then npm ci --force; \
  elif [ -f yarn.lock ]; then yarn --frozen-lockfile --force; \
  elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && corepack prepare pnpm@latest --activate && pnpm i --frozen-lockfile --force; \
  else npm install --force; \
  fi

FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
ENV NEXT_TELEMETRY_DISABLED=1
RUN \
  if [ -f package-lock.json ]; then npm run nx build website; \
  elif [ -f yarn.lock ]; then yarn nx build website; \
  elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && pnpm run nx build website; \
  else npm run nx build website; \
  fi

# FROM base AS production-deps
# WORKDIR /app
# COPY package.json yarn.lock* package-lock.json* pnpm-lock.yaml* ./
# RUN \
#   if [ -f package-lock.json ]; then npm ci --only=production; \
#   elif [ -f yarn.lock ]; then yarn install --production --frozen-lockfile; \
#   elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && pnpm i --prod --frozen-lockfile; \
#   else npm install --production; \
#   fi

FROM base AS runner
WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000
ENV HOSTNAME="0.0.0.0"

RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

COPY --from=builder /app/apps/website/.next/standalone/apps/website ./
COPY --from=builder /app/apps/website/.next/standalone/node_modules ./node_modules
COPY --from=builder /app/apps/website/.next/static ./.next/static
COPY --from=builder /app/apps/website/package.json ./package.json
# COPY --from=production-deps /app/node_modules ./node_modules


USER nextjs

EXPOSE 3000

CMD ["node", "server.js"]