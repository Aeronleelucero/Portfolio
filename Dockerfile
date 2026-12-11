# syntax=docker/dockerfile:1
FROM node:22-alpine
WORKDIR /app

# Use the Yarn version pinned in package.json ("packageManager")
RUN corepack enable

COPY package.json yarn.lock .yarnrc.yml ./
RUN yarn install --immutable

COPY . .
RUN yarn build

EXPOSE 8080
CMD ["yarn", "preview", "--host", "0.0.0.0", "--port", "8080", "--strictPort"]
