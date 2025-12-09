FROM httpd:2.4

RUN htpasswd -bcd /usr/local/apache2/.htpasswd-api   foo bar && \
    htpasswd -bcd /usr/local/apache2/.htpasswd-proxy bar baz

COPY ./htdocs /usr/local/apache2/htdocs/
COPY ./conf/httpd.conf /usr/local/apache2/conf/httpd.conf
COPY ./conf/proxy.conf /usr/local/apache2/conf/proxy.conf

