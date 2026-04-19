## 개발용 CDN 서버

### 핵심 설명

#### gzip
 - 1KB 이상 파일만 압축 (gzip_min_length 1024)
 - JS, CSS, JSON 등만 압축 (이미지 제외 → 이미 압축됨)

#### CORS
 - * 허용 → 어디서든 이미지/JS 가져올 수 있음
 - always 옵션 → 에러 응답에도 헤더 유지 (중요)

#### OPTIONS 처리
 - 브라우저 preflight 요청 대응

#### ETag 강화
 - etag on + if_modified_since exact
   → 브라우저가 304 응답 적극 활용

#### 캐싱 전략
 - JS/CSS/이미지 → immutable (최강 캐싱)
 - HTML → no-cache (항상 재검증)

#### Brotli vs gzip 우선순위
 - 브라우저가 Brotli 지원 → Brotli 사용
 - 아니면 → gzip fallback
👉 자동으로 협상됨 (Accept-Encoding)

#### brotli_static on (성능 핵심)

```bash
# 미리 압축
brotli app.js -o app.js.br
gzip -k app.js
```
 → 요청 시 CPU 사용 없이 바로 응답
 → CDN처럼 동작

#### 주의
 - Alpine 패키지의 Brotli 모듈은 버전 의존 있음
 - 빌드 실패 시:
   → nginx:mainline-alpine 사용 추천

### 폴더 구조

project/
├── Dockerfile
├── nginx.conf
└── static/
    ├── image.png
    └── test.js

### 실행 방법

```bash
docker build -t my-cdn .
docker run -d -p 8080:80 my-cdn
```

### 접속:

```
http://localhost:8080/image.png
```