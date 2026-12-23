# INC-01 · Диагностика LT-22

- URL: http://127.0.0.1:8080/variants/LT-22/
- До исправления: HTTP/1.1 403 Forbidden
- Права на файл до: ---------- (000), владелец vscode:root
- Лог Nginx: open() "/usr/share/nginx/html/variants/LT-22/index.html" failed (13: Permission denied)
- Исправление: chmod 644 web/public/variants/LT-22/index.html
- После исправления: HTTP/1.1 200 OK
- Права после: -rw-r--r-- (644)
- docker compose ps: app, db, nginx — Up
