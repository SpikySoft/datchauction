# Dutch Auction

Веб-версия голландского аукциона: Spring MVC, Thymeleaf и MySQL.

## Запуск

Нужны Docker и Docker Compose v2.

```bash
docker compose up --build -d
```

Приложение: http://127.0.0.1:8080

Остановить: `docker compose down`. Данные MySQL остаются в volume. `docker compose down -v` удаляет и их.

Пароль базы для локального запуска можно переопределить в `.env` (`MYSQL_PASSWORD`, `MYSQL_ROOT_PASSWORD`).

## Пользователи

| Логин | Пароль | Роль |
|---|---|---|
| admin | admin | администратор |
| seller | seller | продавец |
| buyer | buyer | покупатель |
