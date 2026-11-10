# Allow build scripts to be referenced without being copied into the final
# image.
FROM scratch AS ctx
COPY build /
COPY system /system

# Base image.
FROM quay.io/fedora/fedora-silverblue:latest

# Most modifications live in this script.
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    /ctx/build.sh

# Verify final image and contents are correct.
RUN bootc container lint
