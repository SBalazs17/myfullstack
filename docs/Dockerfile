FROM node:24-alpine

WORKDIR /app

RUN corepack enable
RUN corepack prepare pnpm@10 --activate

RUN pnpm config set store-dir /root/.local/share/pnpm/store

RUN apk add --no-cache \
    git \
    bash \
    fish

COPY package.json pnpm-lock.yaml ./

RUN pnpm install --frozen-lockfile

EXPOSE 3000

CMD ["pnpm", "docs:dev"]