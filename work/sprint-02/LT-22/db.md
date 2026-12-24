# S2-02 · Вариант 2.2 · LT-22

- Схема: `s2_lt`
- Объект: `s2_lt.shipments`
- Поля: `tracking`, `destination`
- Роли: `s2_reader`, `s2_editor`

## Матрица прав

| Роль | SELECT | INSERT | UPDATE | DELETE |
|---|---|---|---|---|
| s2_reader | да | нет | нет | нет |
| s2_editor | да | да | да | нет |

## Проверки через SET ROLE (с ROLLBACK)

- `s2_reader`: SELECT → OK; INSERT → permission denied.
- `s2_editor`: INSERT/UPDATE → OK; DELETE → permission denied.
- Все тестовые изменения откатаны через `ROLLBACK`.

## API health

`curl -i http://127.0.0.1:8080/api/health` → 200, `"database":"connected"`.