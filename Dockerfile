FROM node:24-alpine

WORKDIR .
COPY package*.json ./
COPY .env ./

RUN npm install

COPY . .

EXPOSE $PORT
ENV NODE_ENV $NODE_ENV

CMD ["sh", "-c", "npm run dev"]
