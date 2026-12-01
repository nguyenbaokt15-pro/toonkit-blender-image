#!/usr/bin/env bash
# RunPod gửi khoá SSH qua biến PUBLIC_KEY; bật sshd rồi giữ máy chạy (render.sh tự SSH vào và tự xoá máy khi xong).
mkdir -p ~/.ssh && chmod 700 ~/.ssh
[ -n "$PUBLIC_KEY" ] && echo "$PUBLIC_KEY" >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys
ssh-keygen -A
/usr/sbin/sshd
echo "toonkit-blender ready: $(blender --version | head -1)"
exec sleep infinity
