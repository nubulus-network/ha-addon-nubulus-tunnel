ARG BUILD_FROM
ARG TUNNEL_VERSION=v3.2.0

# Stage 1: extract the tunnel-agent binary from the upstream image.
#
# The tag below MUST point at a multi-arch image (amd64 + arm64 + armv7). This
# FROM carries no --platform on purpose: BuildKit resolves it to TARGETPLATFORM,
# and a plain `docker build` resolves it to the host, so both paths pick the
# binary that matches the add-on being built. Pinning a single-arch tag here
# silently produces an aarch64 image holding an amd64 binary, which only fails
# at start-up with "exec format error".
FROM code.as210469.net/nubulusnetworkopensource/tunnel:${TUNNEL_VERSION} AS extract

# Stage 2: build the final add-on image on top of the HA base
FROM ${BUILD_FROM}

ARG BUILD_ARCH

LABEL io.hass.version="1.1.0"
LABEL io.hass.type="addon"
LABEL io.hass.arch="${BUILD_ARCH}"

COPY --from=extract /usr/local/bin/tunnel-agent /usr/local/bin/tunnel-agent
COPY run.sh /run.sh

RUN chmod +x /usr/local/bin/tunnel-agent /run.sh

CMD ["/run.sh"]
