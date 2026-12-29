FROM node:20 AS builder
 
WORKDIR /app
COPY . .

ENV npm_config_registry=https://registry.npmmirror.com

RUN npm install -g pnpm@9.15.9
RUN pnpm install
RUN pnpm run build
 
EXPOSE 8000
CMD pnpm run start
