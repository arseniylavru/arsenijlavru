mkdir -p reports/sprint-02
cat > reports/sprint-02/INC-02.md <<'EOF'
# INC-02 · Отчёт компании

## Компания, участники, варианты и роли
- Компания: LogiTrans
- Вариант: 2.2 / LT-22 (Склад №2)
- Участники: arsenijlavru (исполнитель)
- Роли БД: s2_reader, s2_editor
- Объект: s2_lt.shipments
- Среда: Codespace, ветка sprint-02/incident-02

## Обращение: время, ожидаемая политика, фактическое поведение
- Время обнаружения: 2026-12-22T15:23:43Z
- Ожидаемая политика S2-02:
  - s2_reader: только SELECT
  - s2_editor: SELECT, INSERT, UPDATE; DELETE запрещён
- Фактическое поведение: у s2_reader появилось право INSERT на s2_lt.shipments.

## Масштаб и исходные проверки (до изменения)
- До запуска сценария матрица прав соответствовала S2-02 (приложен вывод).
- API health = 200, /api/info показывает вариант LT-22.
- После --prepare: INSERT у s2_reader есть только на s2_lt.shipments; другие таблицы/схемы не затронуты (вывод приложен).

## Гипотезы, команды, факты и выводы

| Гипотеза | Команда / действие | Наблюдение | Вывод |
|---|---|---|---|
| H1: лишняя привилегия выдана s2_reader | запрос role_table_grants | у s2_reader есть INSERT | подтверждена |
| H2: затронуты другие объекты | запрос INSERT-привилегий s2_reader | только s2_lt.shipments | опровергнута |
| H3: DELETE также нарушен | SET ROLE s2_reader; DELETE ... | permission denied | опровергнута |
| H4: API работает штатно | curl /api/health, /api/info | 200, LT-22 | подтверждена |

## Установленная причина и её доказательство
Причина: роль s2_reader получила привилегию INSERT на s2_lt.shipments (GRANT INSERT ON ... TO s2_reader).
Доказательство: вывод information_schema.role_table_grants до и после, попытка INSERT под SET ROLE s2_reader (ошибка sequence/permission denied).

## Минимальное исправление и обоснование
Выполнено: REVOKE INSERT ON s2_lt.shipments FROM s2_reader.
Обоснование: отзывается ровно одна лишняя привилегия; права s2_reader (SELECT) и s2_editor (SELECT/INSERT/UPDATE) не затронуты; DELETE остаётся запрещён.

## Повторные проверки разрешения и отказа, API, итог
- Матрица прав снова соответствует S2-02 (4 строки).
- s2_reader: SELECT — разрешён; INSERT/UPDATE/DELETE — запрещены.
- s2_editor: SELECT/INSERT/UPDATE — разрешены; DELETE — запрещён.
- API health = 200, /api/info — LT-22.
- Итог: политика восстановлена, инцидент закрыт.

## Рекомендации и личный вклад
- Рекомендации: не запускать сценарии подготовки в основном Codespace; сверять матрицу прав с S2-02; хранить патчи и сценарии вне GitHub; фиксировать время и выводы до исправления.
- Личный вклад: arsenijlavru — подготовка среды, запуск --prepare, сбор доказательств, REVOKE, повторные проверки, оформление отчёта.
