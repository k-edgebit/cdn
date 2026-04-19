# id: cdn-dockerfile-precompress-01

# -------------------------
# 1️⃣ 빌드 단계 (압축 수행)
# -------------------------
FROM alpine:latest AS builder

RUN apk add --no-cache brotli gzip findutils

WORKDIR /build
COPY ./static ./static

# 모든 정적 파일 압축
RUN find ./static -type f \( \
    -name "*.js" -o \
    -name "*.css" -o \
    -name "*.html" -o \
    -name "*.svg" -o \
    -name "*.json" \
\) -exec sh -c '
    for file do
        brotli -f -o "$file.br" "$file"
        gzip -kf "$file"
    done
' sh {} +

# -------------------------
# 2️⃣ 실행 단계 (nginx)
# -------------------------
FROM nginx:alpine

# Brotli 모듈 설치
RUN apk add --no-cache nginx-mod-http-brotli

# 모듈 활성화
RUN echo "load_module modules/ngx_http_brotli_filter_module.so;" >> /etc/nginx/nginx.conf && \
    echo "load_module modules/ngx_http_brotli_static_module.so;" >> /etc/nginx/nginx.conf

# 기본 설정 제거
RUN rm /etc/nginx/conf.d/default.conf

# nginx 설정
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 압축된 파일 복사
COPY --from=builder /build/static /cdn

EXPOSE 80