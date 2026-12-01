# Toon 3D Kit — máy render Cycles trên RunPod: Blender đóng sẵn, khởi động là render được (không apt, không tải Blender).
# Build bằng GitHub Actions (.github/workflows/build.yml) -> ghcr.io/<tài khoản>/toonkit-blender:5.2.2
FROM ubuntu:24.04

ARG BLENDER=5.2.2
ARG SERIES=5.2
ENV DEBIAN_FRONTEND=noninteractive \
    NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=all

# Thư viện Blender cần dù không mở cửa sổ + SSH (render.sh điều khiển qua SSH) + python3 (remote.sh đọc topic.json)
RUN apt-get update && apt-get install -y --no-install-recommends \
        libxi6 libxxf86vm1 libxfixes3 libxrender1 libxkbcommon0 libsm6 libice6 libgl1 libegl1 \
        libx11-6 libxext6 libglu1-mesa \
        openssh-server python3 xz-utils wget ca-certificates procps \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /run/sshd

# Cùng bản Blender với Mac để hình giống hệt
RUN wget -q "https://download.blender.org/release/Blender${SERIES}/blender-${BLENDER}-linux-x64.tar.xz" -O /tmp/b.tar.xz \
    && mkdir -p /opt/blender && tar -xf /tmp/b.tar.xz -C /opt/blender --strip-components=1 && rm /tmp/b.tar.xz \
    && ln -s /opt/blender/blender /usr/local/bin/blender \
    && blender --version | head -1   # build lỗi ngay nếu thiếu thư viện

COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
