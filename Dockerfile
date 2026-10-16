FROM node:22-alpine

RUN apk add --no-cache su-exec

WORKDIR /app
COPY . .

# A Windows checkout can deliver CRLF, which breaks a shell script.
RUN sed -i 's/\r$//' /app/docker-entrypoint.sh && chmod +x /app/docker-entrypoint.sh

ENV PORT=8080 \
    DATA_DIR=/data \
    PUID=1000 \
    PGID=1000

RUN mkdir -p /data && chown -R node:node /data

VOLUME ["/data"]
EXPOSE 8080

# Starts as root only long enough to chown /data, then runs node as PUID:PGID.
ENTRYPOINT ["/app/docker-entrypoint.sh"]
CMD ["node", "server.js"]
