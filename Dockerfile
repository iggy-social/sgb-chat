FROM node:18-bookworm-slim

WORKDIR /app

# build tools for native modules (re2)
RUN apt-get update && apt-get install -y --no-install-recommends python3 make g++ ca-certificates git && rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

EXPOSE 3000 24678

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
