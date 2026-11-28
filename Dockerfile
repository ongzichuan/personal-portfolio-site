FROM node:22-alpine AS dependencies
WORKDIR /deps
RUN npm pack three@0.170.0 --ignore-scripts && tar -xzf three-0.170.0.tgz
FROM nginx:stable-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
COPY --from=dependencies /deps/package/build/ /usr/share/nginx/html/vendor/
COPY --from=dependencies /deps/package/LICENSE /usr/share/nginx/html/vendor/LICENSE
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD wget -q -O /dev/null http://127.0.0.1/healthz || exit 1
