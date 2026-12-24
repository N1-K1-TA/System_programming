# ЛР7 в VS Code и WSL

В VS Code открой папку репозитория в Ubuntu WSL2 (x86-64). В терминале из корня репозитория:

```bash
sudo apt update
sudo apt install -y fasm build-essential libncurses-dev python3 python3-mpmath pulseaudio-utils
bash lab_7/run-wsl.sh
```

Скрипт собирает обе работы и запускает проверки. Перед проверкой закрой игровой сервер на порту 39023. Для отдельных запусков ниже используй новый терминал из корня репозитория.

## Запуск ЛР7

```bash
cd lab_7
bash build.sh
./task1.out
```

В приглашении `>` введи по одной строке:

```text
task2 input5.txt every-third.txt 3
task5 input5.txt swing.txt 5 4
task
exit
```

В окне ЛР6 нажми английскую `u` для возврата, `d` меняет скорость. После выхода из оболочки проверь файлы и запусти задание с потоками:

```bash
cat every-third.txt; echo
cat swing.txt; echo
./task2.out
```

Для входа 123456789 ожидаются 369 и 564738291. Для автоматической проверки из lab_7 выполни `bash check.sh`.

Для звука в отдельном терминале из корня выполни `python3 lab_7/play_beeps.py`. В оболочке ЛР7 введи `task2 input5.txt 5 4 6`, затем `start`. Дождись вывода перед выходом. Для воспроизведения нужен WSLg с PulseAudio. Без него остаётся текстовый вывод. Останови помощник через Ctrl+C.

Сборка использует ../lab_6/lab6.asm. Команды task2 и task5 используют [исходники ЛР5](https://github.com/shehatesdenis/System_programming/tree/ced792439237ec5c1733b99b8ddf3453d50c1e00/Lab_5) из helpers. Они отличаются от программ в папке lab_5 этого репозитория.
