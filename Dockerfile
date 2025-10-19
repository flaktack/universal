FROM docker.io/library/debian:trixie AS builder

WORKDIR /src
COPY . /src/

RUN apt update \
    && apt-get -y install --no-install-recommends make gcc libzmq3-dev \
    && make \
    && make install PREFIX=/usr

FROM docker.io/library/debian:trixie

WORKDIR /app

RUN apt update \
    && apt-get -y install --no-install-recommends libzmq5

COPY --from=builder /usr/bin/universal-* /usr/bin/

EXPOSE 7658

ENTRYPOINT ["/usr/bin/universal-sub-xpubxsub-timeout"]
CMD []
