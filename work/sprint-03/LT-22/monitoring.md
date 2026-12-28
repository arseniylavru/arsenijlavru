# S3-01 · Мониторинг и диагностика · Вариант 2.2 (LT-22)

## 1. Исходное состояние стенда
- docker compose ps: app, db (healthy), nginx — Up.
- /api/health → 200, {"status":"ok","database":"connected","service":"pm01-tickets"}.
- /api/s3-check-LT-22 → 404, {"error":"Маршрут не найден","path":"/api/s3-check-LT-22"}.

## 2. Журнал Nginx
В журнале Nginx зафиксированы оба события:
- GET /api/health → 200;
- GET /api/s3-check-LT-22 → 404.

## 3. SELECT 1 в health
Health-check выполняет SELECT 1 к PostgreSQL — минимальный запрос, подтверждающий, что соединение с БД установлено и сервер отвечает. Если SELECT 1 не выполняется, health возвращает 500.

## 4. Опыт health/tickets при трёх состояниях БД

| Состояние БД | /api/health | /api/tickets | Вывод |
|---|---|---|---|
| Доступна | 200 | 200 (count=3) | Сервис работает |
| Недоступна (docker compose stop db) | 500 | 500 | health и tickets показывают ошибку |
| Восстановлена (docker compose start db) | 200 | 200 (count=3) | Сервис восстановлен |

## 5. PCAP
Проанализирован демонстрационный PCAP-файл http-demo.pcapng из репозитория преподавателя (sprint-03/examples/wireshark).
В файле 10 пакетов: TCP handshake (пакеты 1–2), HTTP-запрос GET /demo → 200 OK (пакеты 3–5), закрытие соединения (пакеты 6–10).
Индивидуальные запросы /api/health и /api/s3-check-LT-22 в демо-PCAP отсутствуют — они подтверждены в живом стенде (Postman, curl, журнал Nginx).
Скриншот Wireshark приложен.

## 6. Вывод
- Индивидуальный маршрут /api/s3-check-LT-22 возвращает 404 — ожидаемое поведение.
- Health-check корректно реагирует на состояние БД: 200 при доступной, 500 при недоступной, 200 после восстановления.
- После опыта сервисы работают: /api/health 200, /api/tickets 200.