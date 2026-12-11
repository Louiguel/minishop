FROM nginx:latest
COPY . /usr/share/nginx/html
RUN apt-get update && apt-get install -y curl
EXPOSE 80
