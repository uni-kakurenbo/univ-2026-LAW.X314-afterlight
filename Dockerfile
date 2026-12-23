# syntax=docker/dockerfile:1
FROM caddy:2-alpine

ARG RELEASE=https://github.com/uni-kakurenbo/univ-2026-LAW.X314-afterlight/releases/download/v105

ADD --chmod=644 --checksum=sha256:5203348f6950448afe7f4178c7d2e13fd3c7b506f49e42cc3d60b1db3b191362 ${RELEASE}/Afterlight.web.mp4 /public/Afterlight.web.mp4
ADD --chmod=644 --checksum=sha256:6c3a676d3479e17456df52210a837675436204b8dadce30aa65b6bd844b4651c ${RELEASE}/Morning.web.mp4 /public/Morning.web.mp4
ADD --chmod=644 --checksum=sha256:ab3ea0f067f2a89df422dd3c355df594a4a57bed85258919770b93de4c68723b ${RELEASE}/Breeze.web.mp4 /public/Breeze.web.mp4

COPY public/ /public/

CMD ["caddy", "file-server", "--root", "/public", "--listen", ":80"]
