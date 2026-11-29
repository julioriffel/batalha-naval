FROM node:22-alpine

WORKDIR /app

# Instalar dependências
COPY package*.json ./
RUN npm ci --omit=dev

# Copiar código fonte e ajustar permissões para execução non-root (UID 1000)
COPY . .
RUN mkdir -p /app/data && chown -R node:node /app

USER node

# Expor porta padrão
ENV PORT=3000
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD node -e "fetch('http://127.0.0.1:3000/').then(r => { if (!r.ok) process.exit(1) }).catch(() => process.exit(1))"

CMD ["node", "server.js"]
