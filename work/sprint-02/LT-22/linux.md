# S2-01 · Вариант 2.2 · LogiTrans / Склад №2 (LT-22)

## 1. Параметры ресурса
- Путь: `/opt/pm01-s2/status.txt`
- Содержимое: `unit=LT-22`
- Владелец: root
- Права: `640` (rw-r-----)

## 2. Матрица доступа (этап: до выдачи ACL)
| Субъект | Права |
|---|---|
| Владелец (root) | rw- |
| Группа | r-- |
| Остальные | --- |

## 3. Проверка обычных прав
Команда: `ls -l /opt/pm01-s2/status.txt`
Результат: `-rw-r-----+ 1 root root 11 ... status.txt`

## 4. Выдача ACL
Команда: `sudo setfacl -m u:vscode:r /opt/pm01-s2/status.txt`
Результат `getfacl`: появилась строка `user:vscode:r--`, маска `mask::r--`.

## 5. Отзыв ACL
Команда: `sudo setfacl -x u:vscode /opt/pm01-s2/status.txt`
Результат `getfacl`: строка `user:vscode` удалена, ACL вернулся к исходному.

## 6. Скрипт check-service.sh
- Проверяет наличие файла `/opt/pm01-s2/status.txt`.
- Проверяет строку `unit=LT-22`.
- Возвращает 0 при успехе, 1 при ошибке.

### Запуск 1 (успех, ACL выдан)
```
$ ./work/sprint-02/LT-22/check-service.sh
OK: ресурс содержит unit=LT-22
$ echo $?
0
```

### Запуск 2 (сбой, файл отсутствует)
```
$ ./work/sprint-02/LT-22/check-service.sh
FAIL: файл /opt/pm01-s2/status.txt не найден
$ echo $?
1
```