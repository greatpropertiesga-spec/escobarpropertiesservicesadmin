FROM nginx:alpine
COPY . /usr/share/nginx/html
RUN printf 'server {\n\
  listen 80;\n\
  root /usr/share/nginx/html;\n\
  index admin.html;\n\
  add_header X-Frame-Options DENY always;\n\
  add_header X-Content-Type-Options nosniff always;\n\
  add_header Referrer-Policy strict-origin-when-cross-origin always;\n\
  add_header Permissions-Policy "camera=(), microphone=(), geolocation=()" always;\n\
  location / { try_files $uri $uri/ /admin.html =404; }\n\
}' > /etc/nginx/conf.d/default.conf
EXPOSE 80
