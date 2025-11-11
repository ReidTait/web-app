FROM node:25-slim

WORKDIR /app

# Copy the package.json file first to install the dependencies
COPY package.json .

RUN npm install

# Copy the rest of the application code after the dependencies are installed to avoid re-installing them on every code change
COPY . .

EXPOSE 8080

CMD ["node", "app.js"]