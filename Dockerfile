FROM golang:alpine AS build

RUN apk add --no-cache make gzip

WORKDIR /src
COPY . .

RUN make

FROM alpine:latest

COPY --from=build /src/build/salsa /usr/local/bin/salsa
COPY --from=build /src/doc/*.gz /usr/local/share/man/man1/

CMD ["salsa", "-h"]
