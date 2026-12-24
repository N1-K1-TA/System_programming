# ЛР8 в VS Code и WSL

В VS Code открой папку репозитория в Ubuntu WSL2 (x86-64). В терминале из корня репозитория:

```bash
sudo apt update
sudo apt install -y fasm build-essential libncurses-dev python3 python3-mpmath pulseaudio-utils
bash lab_7/run-wsl.sh
```

Скрипт собирает обе работы и запускает проверки. Перед проверкой закрой игровой сервер на порту 39023. Для отдельных запусков ниже используй новый терминал из корня репозитория.

## Крестики-нолики

В первом терминале:

```bash
cd lab_8
bash build.sh
./task1.out server
```

Во втором терминале той же Ubuntu:

```bash
cd lab_8
./task1.out client 127.0.0.1
```

Сервер играет за X и ходит первым. По очереди вводи номера свободных клеток от 1 до 9. Порт TCP 39023.

## Косинусный ряд и проверки

Из lab_8 после завершения игры:

```bash
./task2.out 1 0.0001
/usr/bin/python3 check.py
```

Проверки запускают сервер и клиент самостоятельно и сверяют вычисление ряда с mpmath.
