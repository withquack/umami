FROM docker.umami.is/umami-software/umami:latest
USER root
RUN apk add --no-cache postgresql17 postgresql17-contrib su-exec
ENV PATH=/usr/libexec/postgresql17:$PATH
COPY start.sh /start.sh
CMD ["sh", "/start.sh"]
