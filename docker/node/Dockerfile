FROM node:24-alpine

WORKDIR /app

RUN corepack enable
RUN corepack prepare pnpm@10 --activate

RUN apk add --no-cache \
    git \
    bash \
    fish

EXPOSE 5173

CMD ["pnpm", "dev", "--host"]