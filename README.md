# Java-калькулятор

Консольный калькулятор на Java 21. Введите число, операцию и второе число.
Операции применяются к текущему результату. Для сброса введите `c`, для выхода `s`.

## Сборка из корня проекта

```sh
docker build -t calculator:local .
docker run --rm -it calculator:local
```

JDK компилирует Main.java и собирает JAR. В финальный образ с JRE копируется только JAR.

## Запуск из GitHub Container Registry

Возьмите полный SHA коммита с успешным [запуском Actions](https://github.com/Sshitsu/HomeWorkSkilfactoryCalculator/actions/workflows/ci-cd.yml).
Тег состоит из префикса `sha-` и 40 символов SHA. В Bash из корня проверенного коммита:

```bash
IMAGE="ghcr.io/sshitsu/skillfactory-calculator:sha-$(git rev-parse HEAD)"
docker pull "$IMAGE"
docker run --rm -it "$IMAGE"
```

Если пакет закрыт, требуется доступ на чтение пакета и вход через `docker login ghcr.io`.
Не сохраняйте токены в репозитории.

## Проверка

```bash
bash smoke-test.sh "$IMAGE"
```

Сценарий передаёт 12, +, 8, *, 3, s и проверяет результаты 20 и 60.
При push в master или ручном запуске publish собирает и проверяет образ,
затем отправляет его в GHCR. На отдельной машине verify скачивает образ и повторяет проверку.
