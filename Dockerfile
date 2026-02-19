FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css
COPY image.jpg /usr/share/nginx/html/image.jpg

EXPOSE 8085

RUN sed -i 's/listen       80;/listen       8085;/g' /etc/nginx/conf.d/default.conf

CMD ["nginx", "-g", "daemon off;"]