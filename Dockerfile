FROM node:20-alpine

WORKDIR /usr/src/app

# Install dependencies first (cached between builds)
COPY package*.json ./
RUN npm ci --omit=dev

# Copy the application code
COPY . .

EXPOSE 3000

CMD ["node", "server.js"]
