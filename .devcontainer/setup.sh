#!/bin/bash
set -e

echo ""
echo "============================================"
echo "  Lumen (shortform-studio) — Codespace 초기화"
echo "============================================"
echo ""

echo "==> [1/4] FFmpeg + 한글 폰트 설치"
sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends \
    ffmpeg \
    fonts-noto-cjk \
    fonts-noto-cjk-extra \
    fontconfig
sudo fc-cache -fv > /dev/null

echo ""
echo "==> [2/4] Python 의존성 설치"
cd backend
pip install --upgrade pip --quiet
pip install -r requirements.txt --quiet

echo ""
echo "==> [3/4] .env 파일 준비"
if [ ! -f .env ]; then
    cp .env.example .env
    echo "    .env 생성 완료 (placeholder 값)"
    echo "    Codespaces secrets가 설정되어 있으면 그 값이 우선 적용됩니다."
else
    echo "    .env 이미 존재 — 건너뜀"
fi

echo ""
echo "==> [4/4] 설치 검증"
echo -n "    FFmpeg: " && ffmpeg -version | head -n 1
echo -n "    Python: " && python --version
echo -n "    한글 폰트: " && fc-list | grep -i "noto.*cjk" | wc -l | xargs echo "개 발견"

cd ..

echo ""
echo "============================================"
echo "  ✓ 초기화 완료"
echo "============================================"
echo ""
echo "다음 명령으로 백엔드 시작:"
echo "  cd backend"
echo "  uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"
echo ""
echo "Codespaces가 자동으로 포트 8000을 외부 URL로 노출합니다."
echo ""