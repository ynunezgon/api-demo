# ---------- Etapa 1: compilación ----------
FROM node:24-alpine AS builder
WORKDIR /app
# Primero lo que cambia menos (aprovecha el caché de capas)
COPY package*.json ./
# Instala todas las dependencias, incluidas las de desarrollo
RUN npm ci
COPY . .
RUN npm test
# Deja solo las dependencias de producción
RUN npm ci --omit=dev

# ---------- Etapa 2: producción ----------
FROM node:14-alpine
ENV NODE_ENV=production
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./
COPY --from=builder /app/src ./src
# No corre como root
USER node
EXPOSE 3000
CMD ["node", "src/index.js"]
