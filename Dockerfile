FROM alpine:3.18 AS build

RUN apk update
RUN apk add build-base cmake linux-headers lzo-dev openssl-dev protobuf-dev xz-dev zlib-dev

COPY cmake cmake
COPY CMakeLists.txt .
COPY *.proto .
COPY *.hh .
COPY *.h .
COPY *.c .
COPY *.cc .

RUN cmake --install-prefix=/usr .
RUN make

FROM alpine:3.18

RUN apk update
RUN apk add fuse3 lzo ntfs-3g openssl protobuf xz zlib

COPY --from=build zbackup /usr/bin

CMD ["zbackup"]
