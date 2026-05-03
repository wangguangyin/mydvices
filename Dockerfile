FROM docker.io/v2fly/v2fly-core:latest
RUN apk update && apk add --no-cache nginx && rm -rf /var/cache/apk/*
COPY nginx.conf /etc/nginx/nginx.conf
COPY config.json /etc/v2ray/config.json
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
ENTRYPOINT ["sh", "-c"]
CMD ["\
sed -i \"s/myid/$ID/g\" /etc/v2ray/config.json && \
sed -i \"s/9999/$ALTERID/g\" /etc/v2ray/config.json && \
nginx & \
exec /usr/bin/v2ray run -c /etc/v2ray/config.json \
"]
