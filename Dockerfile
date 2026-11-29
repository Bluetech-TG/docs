# syntax=docker/dockerfile:1

ARG NODE_VERSION=24-alpine

FROM node:${NODE_VERSION} AS base

WORKDIR /app

COPY package*.json ./

# ── Development ───────────────────────────────────────────────────────────────
FROM base AS development

RUN npm ci

COPY . .

EXPOSE 4321

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]

# ── Build ─────────────────────────────────────────────────────────────────────
FROM base AS builder

ARG ASTRO_BASE=/docs
ARG ASTRO_SITE=https://bluetech-tg.github.io
ENV ASTRO_BASE=${ASTRO_BASE}
ENV ASTRO_SITE=${ASTRO_SITE}

RUN npm ci

COPY . .

RUN npm run build

# ── Production (serveur statique léger) ───────────────────────────────────────
FROM node:${NODE_VERSION} AS production

RUN npm install -g serve@14

WORKDIR /app

COPY --from=builder --chown=node:node /app/dist ./dist

USER node

EXPOSE 4321

CMD ["serve", "dist", "--listen", "4321", "--no-clipboard"]
