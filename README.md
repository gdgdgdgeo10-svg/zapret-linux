<div align="center">

# zapret-linux

**Управление 24 профилями zapret2 в одном окне**

![Arch Linux](https://img.shields.io/badge/Arch_Linux-x86__64-1793D1?logo=archlinux&logoColor=white)
![GTK](https://img.shields.io/badge/GTK-4-55aa75)
![Версия](https://img.shields.io/badge/версия-1.2.1--3-7957d5)

[**Скачать пакет**](https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.2.1-3/zapret-linux-1.2.1-3-x86_64.pkg.tar.zst) · [Установка](#установка) · [Диагностика](#диагностика)

</div>

Выберите профиль вручную или сравните время ответа YouTube и Discord. В окне приложения можно сменить профиль, остановить службу и включить автозапуск.

## Установка

Для Arch Linux x86_64 с systemd. Скачайте пакет по ссылке выше и откройте терминал **в папке с загруженным файлом**. Распаковывать его не нужно.

```bash
sudo pacman -U ./zapret-linux-1.2.1-3-x86_64.pkg.tar.zst
zapret-linux
```

При переходе с `flowseal-arch` подтвердите замену пакета. Приложение использует прежние настройки `/etc/flowseal.json` и службу `flowseal.service`.

## Первый запуск

1. Выберите профиль. Начните с `general.bat`.
2. Нажмите **Запустить / применить** и подтвердите действие в системном окне.
3. Проверьте соединение. Если всё работает, при желании включите автозапуск.

> [!WARNING]
> **Проверить все** временно меняет сетевые правила для всего компьютера. Во время звонка или загрузки лучше отложить тест. После теста выберите рекомендованный профиль и нажмите **Запустить / применить**.

## Диагностика

| Что проверить | Команда |
| --- | --- |
| Есть ли пакет в текущей папке | `ls -lh *.pkg.tar.zst` |
| Состояние службы | `systemctl status flowseal.service` |
| Последние события | `journalctl -u flowseal.service -n 40 --no-pager` |
| Корректность профилей без запуска службы | `zapret-linux check` |

<details>
<summary>Сборка пакета из репозитория</summary>

Из корня репозитория выполните `makepkg -si` от обычного пользователя с установленным `base-devel`. PKGBUILD упаковывает дерево `usr/`. В него входят [интерфейс на Python](usr/lib/zapret-linux/flow), профили и готовый исполняемый файл nfqws2 для x86_64.

</details>

<details>
<summary>Удаление</summary>

```bash
sudo systemctl disable --now flowseal.service
sudo pacman -R zapret-linux
```

</details>

## Авторы и лицензии

Сборка основана на локальном пакете flowseal-arch 1.2.1-1.1. Профили подготовлены [Flowseal](https://github.com/Flowseal/zapret-discord-youtube), движок [zapret2](https://github.com/bol-van/zapret2) разработал bol-van. [Лицензии компонентов](usr/share/licenses/zapret-linux).
