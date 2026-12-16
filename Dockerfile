FROM amazonlinux
RUN dnf install httpd -y
WORKDIR /var/www/html
COPY index.html .
EXPOSE 80
CMD ["httpd", "-D", "FOREGROUND"]
