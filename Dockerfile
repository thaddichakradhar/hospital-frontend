# build stage
FROM node:20-alpine AS build
WORKDIR /usr/src/app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# production nginx stage
FROM nginx:stable-alpine
COPY --from=build /usr/src/app/build /usr/share/nginx/html
# optional: copy custom nginx conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
