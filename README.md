<div align="center">

# zapret-linux

**Неофициальный Linux-форк [Flowseal/zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube)**

**Управление 24 профилями zapret2 в одном окне**

![Fedora](https://img.shields.io/badge/Fedora-x86__64-294172?logo=fedora&logoColor=white)
![Arch Linux](https://img.shields.io/badge/Arch_Linux-x86__64-1793D1?logo=archlinux&logoColor=white)
![Linux Mint](https://img.shields.io/badge/Linux_Mint-22.x_·_27.x_·_LMDE_7-487E32?logo=linuxmint&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04_·_26.04_LTS-E95420?logo=ubuntu&logoColor=white)
![Debian](https://img.shields.io/badge/Debian_13-amd64-A81D33?logo=debian)
![GTK](https://img.shields.io/badge/GTK-4-55aa75)
![Версия](https://img.shields.io/badge/версия-1.4.0--1-7957d5)

[**Скачать для Fedora**](https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/button-zapret-linux-1.4.0-1.x86_64.rpm) · [**Скачать для Arch**](https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/button-zapret-linux-1.4.0-1-x86_64.pkg.tar.zst) · [**Скачать для Mint, Ubuntu и Debian**](https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/button-zapret-linux_1.4.0-1_amd64.deb) · [Установка](#установка) · [Диагностика](#диагностика)

</div>

Выберите профиль вручную или сравните время ответа YouTube и Discord. В окне приложения можно сменить профиль, остановить службу и включить автозапуск.

## Установка

**Одна команда для Linux Mint 22.x / 27.x, LMDE 7, Fedora с DNF, Ubuntu 24.04 / 26.04 LTS, Debian 13 и Arch Linux (x86_64).** Откройте терминал в любой папке. Понадобятся Bash, curl, sudo и systemd.

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/gdgdgdgeo10-svg/zapret-linux/main/install.sh)"
```

[Установщик](install.sh) определит систему, скачает пакет и проверит SHA-256. Введите пароль sudo и подтвердите установку зависимостей. Затем откройте **zapret-linux** в меню приложений или введите `zapret-linux` в терминале.

В сборках с префиксом `button-` появилась кнопка **Проверить обновления**. Если доступна новая версия, можно скопировать команду для своей системы. Если уже установлена 1.4.0-1, один раз повторите общую команду установки и заново откройте приложение. Автопроверка пропускает сборки с тем же номером.

<details>
<summary>Установка вручную</summary>

Скачайте пакет по ссылке вверху и откройте терминал в папке с файлом.

**Fedora с DNF**

```bash
sudo dnf install ./button-zapret-linux-1.4.0-1.x86_64.rpm
```

Если уже установлена 1.4.0-1, используйте `sudo dnf reinstall ./button-zapret-linux-1.4.0-1.x86_64.rpm`.

Требуется glibc 2.38 или новее. Fedora Atomic не поддерживается.

**Linux Mint 22.x / 27.x, LMDE 7, Ubuntu 24.04 / 26.04 LTS и Debian 13**

```bash
sudo apt install --reinstall ./button-zapret-linux_1.4.0-1_amd64.deb
```

Linux Mint, LMDE, Ubuntu и Debian используют один пакет. В заголовке окна версии 1.4.0-1 указан Debian. Если APT не находит LuaJIT на Ubuntu, проверьте, включён ли репозиторий Universe, и выполните `sudo apt update`.

Для Linux Mint 21.x, LMDE 6, Ubuntu 22.04 и Debian 12 встроенному nfqws2 нужна более новая glibc (≥ 2.38).

**Arch Linux**

```bash
sudo pacman -U ./button-zapret-linux-1.4.0-1-x86_64.pkg.tar.zst
```

</details>

При переходе с `flowseal-arch` подтвердите замену пакета. Приложение использует прежние настройки `/etc/flowseal.json` и службу `flowseal.service`.

## Оформление

Приложение использует системную тему GTK 4. При смене светлого и тёмного режима цвета обновляются без перезапуска, если тема поддерживает оба варианта. На старых версиях GTK приложение читает настройку color-scheme через GSettings.

## Обновления

Начиная с 1.3.0-1 при открытии окна приложение в фоне проверяет стабильные релизы на GitHub. Если для вашей системы есть новая версия, нажмите **Обновить** и подтвердите системный запрос. Приложение сверит SHA-256 и запустит пакетный менеджер. После установки закройте окно и откройте приложение заново. Кнопка **Позже** откладывает предложение до следующего запуска. Без сети приложение продолжит работать.

Если у вас 1.2.1-3 или старше, один раз повторите установку по инструкции выше. Настройки остаются в `/etc/flowseal.json`.

## Первый запуск

1. Выберите профиль. Начните с `general.bat`.
2. Нажмите **Запустить / применить** и подтвердите действие в системном окне.
3. Проверьте соединение. Если всё работает, при желании включите автозапуск.

> [!WARNING]
> **Проверить все** временно меняет сетевые правила для всего компьютера. Во время звонка или загрузки лучше отложить тест. После теста выберите рекомендованный профиль и нажмите **Запустить / применить**.

## Диагностика

| Что проверить | Команда |
| --- | --- |
| Есть ли пакет в текущей папке | `ls -lh *.rpm *.deb *.pkg.tar.zst 2>/dev/null` |
| Состояние службы | `systemctl status flowseal.service` |
| Последние события | `journalctl -u flowseal.service -n 40 --no-pager` |
| Корректность профилей без запуска службы | `zapret-linux check` |

<details>
<summary>Сборка пакета из репозитория</summary>

На Fedora установите `rpm-build` и выполните из корня репозитория

```bash
rpmbuild -bb --define "_sourcedir $PWD" zapret-linux.spec
```

На Linux Mint, LMDE, Ubuntu и Debian 13 выполните `bash build-deb.sh` из корня репозитория. Для Arch Linux выполните `makepkg -si` от обычного пользователя с установленным `base-devel`. PKGBUILD упаковывает дерево `usr/`. В него входят [интерфейс на Python](usr/lib/zapret-linux/flow), профили и готовый исполняемый файл nfqws2 для x86_64.

</details>

<details>
<summary>Удаление</summary>

```bash
sudo systemctl disable --now flowseal.service
# Выберите одну команду для своей системы
# Fedora
sudo dnf remove zapret-linux
# Linux Mint, LMDE, Ubuntu и Debian 13
sudo apt remove zapret-linux
# Arch Linux
sudo pacman -R zapret-linux
```

</details>

## Авторы и лицензии

Сборка основана на локальном пакете flowseal-arch 1.2.1-1.1. Профили подготовлены [Flowseal](https://github.com/Flowseal/zapret-discord-youtube), движок [zapret2](https://github.com/bol-van/zapret2) разработал bol-van. [Лицензии компонентов](usr/share/licenses/zapret-linux).
