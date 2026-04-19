# id: cdn-dockerfile-01
FROM nginx:alpine

# 기본 nginx 설정 제거
RUN rm /etc/nginx/conf.d/default.conf

# 커스텀 설정 추가
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 정적 파일 위치
RUN mkdir -p /cdn

# 기본 파일 (테스트용)
COPY ./static /cdn

EXPOSE 80