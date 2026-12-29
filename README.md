# URL Shortener

Сервис сохраняет длинные ссылки под коротким alias. Приложение и PostgreSQL запускаются через Docker Compose.

## Запуск

```bash
git clone https://github.com/rocot-And/url-shortener_PT.git
cd url-shortener_PT
cp .env.example .env
docker compose up
```

Compose соберёт приложение, запустит PostgreSQL и дождётся его готовности. Приложение само создаст таблицу при подключении к базе.

Сервис доступен по адресу <http://localhost:8082>. Остановка — `Ctrl+C`.

## Настройки по умолчанию

| Параметр | Значение |
| --- | --- |
| HTTP-порт приложения | `8082` |
| Порт PostgreSQL внутри Compose | `5432` |
| База данных | `shortener` |
| Пользователь PostgreSQL | `postgres` |
| Пароль PostgreSQL | `postgres` |
| Пользователь API | `admin` |
| Пароль API | `secret` |

Значения находятся в `.env.example`; при необходимости измени их в локальном `.env`.

## Создать короткую ссылку

```bash
curl -u admin:secret \
  -H 'Content-Type: application/json' \
  -d '{"url":"https://example.com","alias":"example"}' \
  http://localhost:8082/url/
```

Открой `http://localhost:8082/example`, чтобы перейти по сохранённой ссылке.
