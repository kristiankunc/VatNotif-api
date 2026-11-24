FROM node:26-alpine
WORKDIR /app
COPY package.json /app
COPY package-lock.json /app
RUN npm ci
COPY . /app
RUN npx prisma generate
ENV NODE_ENV=production
EXPOSE 3001
CMD ["npm", "start"]