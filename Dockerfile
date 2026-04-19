# id: cdn-dockerfile-brotli-01
FROM nginx:alpine

# nginx + brotli 모듈 설치
RUN apk add --no-cache nginx-mod-http-brotli

# 모듈 활성화
RUN echo "load_module modules/ngx_http_brotli_filter_module.so;" >> /etc/nginx/nginx.conf && \
    echo "load_module modules/ngx_http_brotli_static_module.so;" >> /etc/nginx/nginx.conf

# 기본 설정 제거
RUN rm /etc/nginx/conf.d/default.conf

# 설정 파일 복사
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 정적 파일
COPY ./static /cdn

EXPOSE 80