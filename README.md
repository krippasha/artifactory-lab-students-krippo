# Лабораторная работа: JFrog Artifactory

**Что делаем:** поднимаем свой менеджер артефактов и учимся работать
с ним из командной строки: публиковать, скачивать, проверять,
автоматизировать.

## Как работать

1. Задания лежат в папках `task01-...` … `task15-...`.
   Выполняйте **по порядку** — каждое опирается на предыдущее.
2. В каждой папке свой `README.md` с подробными шагами. Команды даны
   целиком; иногда есть пропуск `____` или пометка **ВПИШИТЕ** — туда
   подставьте своё значение (пароль, версию, одно слово).
3. `pro01`…`pro10` — задания повышенной сложности для тех, кто закончил
   базу. Там скрипты дописываются самостоятельнее.
4. По каждому заданию в конце написано, что сдать в отчёт
   (скриншот или вывод команды).

## Подготовка

```bash
git clone <ссылка-на-репозиторий>
cd artifactory-lab-students
```

Дальше — в `task01-run/README.md`.

## Карта заданий

**Базовый уровень**

| Папка | Тема |
|---|---|
| `task01-run` | ![Запуск стенда](assets/images/task01-run.jpg) |
| `task02-health` | ![Проверка готовности](assets/images/task02-health.jpg) |
| `task03-login` | ![Вход в интерфейс, смена пароля](assets/images/task03-login.jpg) |
| `task04-repo-ui` | ![Создание репозитория в интерфейсе](assets/images/task04-repo-ui.jpg) |
| `task05-repo-api` | ![Список репозиториев через API](assets/images/task05-repo-api.jpg) |
| `task06-build-app` | ![Приложение и архив](assets/images/task06-build-app.jpg) |
| `task07-upload` | ![Публикация артефакта](assets/images/task07-upload.jpg) |
| `task08-ui-artifact` | ![Артефакт в интерфейсе](assets/images/task08-artifacts-ui.jpg) |
| `task09-download` | ![Скачивание](assets/images/task09-download.jpg) |
| `task10-verify` | ![Проверка целостности (sha256)](assets/images/task10-verify.jpg) |
| `task11-new-version` | ![Выпуск версии 1.0.1](assets/images/task11-new-version.jpg) |
| `task12-file-info` | ![Паспорт артефакта через API](assets/images/task12-file-info.jpg) |
| `task13-pipe` | ![Конвейер: достаём sha256](assets/images/task13-pipe.jpg) |
| `task14-checksum` | ![Загрузка с проверкой суммы](assets/images/task14-checksum.jpg) |
| `task15-aql` | ![Поиск по хранилищу (AQL)](assets/images/task15-aql.jpg) |

**Про-уровень**

| Папка | Тема |
|---|---|
| `pro01-cleanup` | Retention: чистка старых версий |
| `pro02-publish` | Полноценный скрипт публикации |
| `pro03-deploy` | Скрипт деплоя последней версии |
| `pro04-permissions` | Права доступа |
| `pro05-secrets` | Пароли вне кода (env, .netrc) |
| `pro06-remote` | Remote-репозиторий и кэш |
| `pro07-virtual` | Virtual-репозиторий |
| `pro08-promotion` | Promotion: из dev в прод |
| `pro09-pipeline` | Мини-CI/CD: publish + deploy |
| `pro10-ci` | GitHub Actions |

## Оценка

дз1 

1 задача - 1 балла

2 задачи - 2 балла

3 - 3

4 - 4

5 - 5

6 - 6

7 - 6

8 - 7

9 - 7

10 - 8

11 - 8

12 - 9

13 - 9

14 - 10

15 - 10

дз2


1 задача - 2 балла

2 задачи - 4 балла

3 - 5

4 - 6

5 - 7

6 - 8

7 - 8

8 - 9

9 - 9

10 - 10


## Если что-то не работает

- Стенд долго стартует — нормально до 3–7 минут: `docker compose logs -f`.
- UI не открывается, хотя API жив — проверьте, что в `docker-compose.yml`
  есть строка `JF_JFCONNECT_ENABLED: "false"` (сервис JFConnect в некоторых
  окружениях ломает загрузку интерфейса).
- `401 Unauthorized` — не тот пароль (нужен заданный при первом входе).
- `400 ... Artifactory Pro` — функция только в платной версии, нормально.
- Начать заново: `docker compose down -v && docker compose up -d`.
