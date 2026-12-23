FROM node:20-alpine As build
WORKDIR /app
COPY package*.json .
RUN npm install
COPY . .

FROM node:20-alpine
WORKDIR /app
COPY --from=build /app /app
EXPOSE 3000
CMD ["node", "index.js"]

