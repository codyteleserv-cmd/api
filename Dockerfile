FROM node:24-alpine
WORKDIR /app
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile
COPY . .
RUN yarn nx build api --configuration=production --prod
EXPOSE 3000
CMD ["node", "dist/apps/api/main.js"]
