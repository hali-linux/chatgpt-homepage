# Cloud Expert 홈페이지 - EC2 배포 안내

## 파일
- `index.html`: 반응형 개인 홈페이지
- `deploy.sh`: Amazon Linux 2023 / Amazon Linux 2용 Apache 배포 스크립트

## 1. EC2 보안 그룹
인바운드 규칙에 아래 항목을 추가합니다.
- HTTP / TCP / 80 / 0.0.0.0/0
- SSH / TCP / 22 / 본인 공인 IP (관리용, 전체 공개 비권장)

## 2. 파일 업로드
로컬 PC에서 EC2로 파일을 복사합니다. 예:
```bash
scp -i my-key.pem index.html ec2-user@EC2_PUBLIC_IP:/home/ec2-user/
```

## 3. EC2에서 Apache 설치 및 배포
```bash
chmod +x deploy.sh
sudo ./deploy.sh
```
또는 수동 설치:
```bash
# Amazon Linux 2023
sudo dnf install -y httpd
# Amazon Linux 2
# sudo yum install -y httpd

sudo cp index.html /var/www/html/index.html
sudo systemctl enable --now httpd
sudo systemctl restart httpd
```

## 4. 접속
브라우저에서 `http://EC2_PUBLIC_IP/` 로 접속합니다.
도메인을 연결한 경우 DNS A 레코드를 EC2의 고정 퍼블릭 IPv4(Elastic IP)에 연결하세요.

## 5. 배포 전 수정할 내용
`index.html`에서 `your-email@example.com`을 실제 문의 이메일로 바꾸고,
소개 문구·경력·프로젝트·자격증 등은 실제 이력에 맞게 수정하세요.

## 참고
이 패키지는 정적 HTML 사이트입니다. 데이터베이스나 별도 백엔드는 필요하지 않습니다.
HTTPS를 적용하려면 도메인 연결 후 인증서(예: Let's Encrypt 또는 AWS Certificate Manager와 로드밸런서)를 구성하세요.
