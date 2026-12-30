FROM ghcr.io/oxsecurity/megalinter-cupcake:v10@sha256:0e62d95de2e4388530579e1cdf531e3752ac70549ab78666c64429bd734dbae7

LABEL org.opencontainers.image.source="https://github.com/step-security/megalinter-flavors-cupcake" \
      org.opencontainers.image.vendor="StepSecurity" \
      org.opencontainers.image.description="MegaLinter cupcake flavor — StepSecurity maintained"

RUN apk add --no-cache jq

COPY stepsecurity-entrypoint.sh /stepsecurity-entrypoint.sh
RUN chmod +x /stepsecurity-entrypoint.sh

ENTRYPOINT ["/stepsecurity-entrypoint.sh"]
