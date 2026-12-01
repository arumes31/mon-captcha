# Monster CAPTCHA — static, buildless site.
# index.html/test.html load main.js as a native ES module; three.js itself
# resolves from the jsdelivr CDN via the importmap in those two files. There
# is no npm install/build step for the shipped game — nginx just serves the
# files as-is.
FROM nginx:1.31.10-alpine@sha256:7fc0fb4af7bf006aeb31aea88069976060f8f0a0a86b667126742cc17f4e31ae

ARG RUNTIME_APK_REFRESH=manual
RUN printf 'Runtime package refresh: %s\n' "$RUNTIME_APK_REFRESH" \
    && apk upgrade --no-cache

COPY index.html /usr/share/nginx/html/index.html
COPY test.html /usr/share/nginx/html/test.html
COPY main.js /usr/share/nginx/html/main.js
COPY style.css /usr/share/nginx/html/style.css
COPY src/ /usr/share/nginx/html/src/
# Embeddable widget for third-party sites (embed/monster-captcha.js) plus its
# integration demo. Served from the same origin as the challenge, because the
# widget derives the challenge origin from its own script src.
COPY embed/ /usr/share/nginx/html/embed/
# Brand mark: the favicon index.html/test.html reference, plus the README's
# banner stills. Without this the image serves a 404 for both.
COPY assets/ /usr/share/nginx/html/assets/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1
