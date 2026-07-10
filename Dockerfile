FROM node:20-alphine
WORKDIR /app
COPY package*.json .
RUN npm install
COPY . .
EXPOSE 5173
CMP ["npm","run","dev","--","--host","0.0.0.0"]
