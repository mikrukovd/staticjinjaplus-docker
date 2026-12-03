# StaticJinjaPlus Docker

Порт для сборки Docker-образов [StaticJinjaPlus](https://github.com/MrDave/StaticJinjaPlus).

Исходников в этом репозитории нет. Нужная версия скачивается с GitHub во время
сборки и проверяется по SHA-256, поэтому подменить код незаметно нельзя.

## Что можно собрать

- версию StaticJinjaPlus — релиз по тегу или свежий код из `main`;
- два варианта базы: Ubuntu (`Dockerfile`) и Python slim (`Dockerfile.slim`).

## Сборка

Последний релиз на Ubuntu (версия по умолчанию — 0.1.1):

```shell
docker build -t staticjinjaplus:latest .
```

То же на python-slim:

```shell
docker build -f Dockerfile.slim -t staticjinjaplus:latest-slim .
```

## Другая версия

Версия задаётся двумя аргументами: `SRC_PATH` — путь к архиву на GitHub,
`SRC_SHA256` — контрольная сумма этого архива.

```shell
URL=https://github.com/MrDave/StaticJinjaPlus/archive/refs/tags/0.1.0.tar.gz
SHA=$(curl -fsSL "$URL" | sha256sum | cut -d' ' -f1)

docker build \
  --build-arg SRC_PATH=refs/tags/0.1.0 \
  --build-arg SRC_SHA256="$SHA" \
  -t staticjinjaplus:0.1.0 .
```

Свежий код из main-ветки:

```shell
URL=https://github.com/MrDave/StaticJinjaPlus/archive/refs/heads/main.tar.gz
SHA=$(curl -fsSL "$URL" | sha256sum | cut -d' ' -f1)

docker build \
  --build-arg SRC_PATH=refs/heads/main \
  --build-arg SRC_SHA256="$SHA" \
  -t staticjinjaplus:develop .
```

## Скрипт

`build.sh` сам скачивает архив, считает контрольную сумму и собирает образ:

```shell
./build.sh refs/tags/0.1.0          # Ubuntu
./build.sh refs/tags/0.1.0 slim     # python-slim
./build.sh refs/heads/main          # свежий код из main
```

## Проверка

```shell
docker run --rm staticjinjaplus:latest
```

В консоли появятся строки `Rendering ...` — образ собрал сайт из встроенного
примера шаблонов.

Свои шаблоны и результат можно подключить томами:

```shell
docker run --rm \
  -v "$PWD/templates:/templates" \
  -v "$PWD/site:/out" \
  staticjinjaplus:latest \
  python3 main.py --srcpath /templates --outpath /out
```
