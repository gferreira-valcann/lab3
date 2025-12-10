FROM node:20

ENV NODE_OPTIONS=--openssl-legacy-provider

WORKDIR /src
COPY package*.json ./
RUN npm install
COPY . .

RUN npm run build

RUN npm install -g serve
CMD ["serve", "-s", "build"]

