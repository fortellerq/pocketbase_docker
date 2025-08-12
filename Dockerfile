# Stage: build pocketbase binary for target arch (amd64)
FROM alpine:3.18 AS build
ARG PB_VERSION
RUN apk add --no-cache curl unzip ca-certificates \
 && curl -L -o /tmp/pocketbase.zip "https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip" \
 && unzip /tmp/pocketbase.zip -d /pb \
 && rm /tmp/pocketbase.zip \
 && chmod +x /pb/pocketbase

# Runtime image
FROM alpine:3.18
RUN apk add --no-cache ca-certificates
COPY --from=build /pb/pocketbase /usr/local/bin/pocketbase
WORKDIR /data
VOLUME ["/data"]
EXPOSE 8090
ENTRYPOINT ["pocketbase"]
CMD ["serve", "--http=0.0.0.0:8090"]
