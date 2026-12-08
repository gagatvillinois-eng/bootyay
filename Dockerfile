FROM debian:bookworm
RUN apt-get update && apt-get install -y --no-install-recommends \
      live-build curl ca-certificates xorriso isolinux grub-efi-amd64-bin \
      grub-pc-bin mtools dosfstools squashfs-tools debootstrap \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /build
COPY . /build
CMD ["bash","/build/build.sh"]
