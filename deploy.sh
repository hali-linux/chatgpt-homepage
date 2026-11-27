#!/bin/bash
set -euo pipefail

if command -v dnf >/dev/null 2>&1; then
  sudo dnf install -y httpd
elif command -v yum >/dev/null 2>&1; then
  sudo yum install -y httpd
else
  echo "지원되는 패키지 관리자를 찾을 수 없습니다 (dnf/yum)." >&2
  exit 1
fi

if [ ! -f ./index.html ]; then
  echo "현재 디렉터리에 index.html이 없습니다." >&2
  exit 1
fi

sudo install -d -m 0755 /var/www/html
sudo install -m 0644 ./index.html /var/www/html/index.html
sudo systemctl enable --now httpd
sudo systemctl restart httpd
echo "배포 완료: http://EC2_PUBLIC_IP/"
