FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY data/analysis.json /usr/share/nginx/html/data/analysis.json
EXPOSE 8080