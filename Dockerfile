# Multi-stage build to compile the MCP server and ship a slim runtime image
ARG BUILDER_IMAGE=node:20
ARG RUNTIME_IMAGE=node:20-alpine
FROM ${BUILDER_IMAGE} AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
RUN npm prune --omit=dev

FROM ${RUNTIME_IMAGE} AS runner
WORKDIR /app
ENV NODE_ENV=production \
    PORT=3000
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist
COPY package*.json ./
EXPOSE 3000
CMD ["node", "dist/index.js"]
