FROM node:22.18

WORKDIR /app

RUN yarn add -D vite

USER 1000

CMD yarn run dev