FROM alpine:latest

ARG BINARY

COPY ${BINARY} /usr/local/bin/salsa
COPY doc/*.gz /usr/local/share/man/man1/

CMD ["salsa", "-h"]
