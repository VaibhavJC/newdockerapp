FROM node:20-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci --no-audit --no-fund || npm install --no-audit --no-fund

COPY . .

RUN npm i -g serve

RUN npm run build   

EXPOSE 3000

CMD ["serve", "-s", "dist", "-l", "5173"]