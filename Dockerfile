FROM nginx:alpine

COPY . /usr/share/nginx/html

EXPOSE 7860

CMD ["sh", "-c", "sed -i 's/80/7860/g' /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]