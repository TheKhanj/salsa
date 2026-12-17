FROM alpine:latest

ARG BINARY

COPY --chmod=755 ${BINARY} /usr/local/bin/salsa
COPY doc/*.gz /usr/local/share/man/man1/

CMD ["salsa", "-h"]
