## 빠른 시작 (Codespaces — 권장)

1. GitHub 레포 페이지 → **Code** → **Codespaces** 탭 → **Create codespace on main**
2. 2~3분 기다리면 자동 초기화 완료 (FFmpeg, Python 의존성, 한글 폰트 설치)
3. Codespaces secrets 설정 — `OPENAI_API_KEY`, `ELEVENLABS_API_KEY`, `ELEVENLABS_VOICE_FRIENDLY`, `INTERNAL_API_TOKEN`
4. 터미널에서:

```bash
cd backend
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

5. VS Code 우측 하단의 "Open in Browser" 클릭 → URL 끝에 `/docs` 붙여 OpenAPI UI 확인

## 빠른 시작 (백엔드 로컬)