# Stage 1: Load the project
FROM ghcr.io/ba-st/pharo-loader:v14.0.1 AS loader

COPY --chown=pharo:users ./source /opt/pharo/source
COPY --chown=pharo:users ./.git /opt/pharo/.git
COPY --chown=pharo:users ./api-tests/load-examples.st /opt/pharo/load-examples.st
RUN pharo st --save --quit load-examples.st

# Stage 2: Copy the resulting Pharo.image with our project loaded
# into a new docker image with just the vm
FROM ghcr.io/ba-st/launchpad:v9

COPY --from=loader --chown=pharo:users /opt/pharo/Pharo.image ./
COPY --from=loader --chown=pharo:users /opt/pharo/Pharo*.sources ./

RUN mkdir logs

CMD ["launchpad-start", "superluminal-service-discovery", "--retry-delay-in-ms=10000"]
