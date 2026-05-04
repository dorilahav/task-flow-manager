FROM nginx:1.29-alpine
COPY *.html assets /usr/share/nginx/html/
COPY *.css *.js /usr/share/nginx/html/
# COPY robots.txt sitemap.xml /usr/share/nginx/html/
COPY default.conf /etc/nginx/conf.d/default.conf