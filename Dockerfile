# syntax=docker/dockerfile:1
FROM caddy:2-alpine

ARG RELEASE=https://github.com/uni-kakurenbo/univ-2026-LAW.X314-afterlight/releases/download/v105

ADD --chmod=644 --checksum=sha256:0825733033d92a61f3f5b3475cb534b564a5ea3d827b04465c0dfec7f663651c ${RELEASE}/Afterlight.mp4 /public/Afterlight.mp4
ADD --chmod=644 --checksum=sha256:ca23cf9913d54f2fd6ae4f2e992c5feea33bbe4ef5a52bfadd65fbf67d6cf43e ${RELEASE}/Morning.mp4 /public/Morning.mp4
ADD --chmod=644 --checksum=sha256:cc61291efd5e76f988e22772dc25651865b9f125e8f599173f94fd100be1d2cb ${RELEASE}/Breeze.mp4 /public/Breeze.mp4

COPY public/ /public/

CMD ["caddy", "file-server", "--root", "/public", "--listen", ":80"]
