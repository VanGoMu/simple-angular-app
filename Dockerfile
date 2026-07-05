FROM node:24-bookworm-slim

WORKDIR /app

COPY package.json package-lock.json ./
COPY .npmrc* ./
RUN --mount=type=cache,target=/root/.npm npm ci

COPY . .

RUN npm run build

ENV PORT=4000
EXPOSE 4000

CMD ["npm", "run", "serve:ssr:simple-angular-app"]