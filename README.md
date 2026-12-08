# TVBox Shell

Лёгкая полноэкранная оболочка для ТВ-бокса на старом железе (Python + GTK4 + Openbox).

Работает на Acer TravelMate B113 (Celeron 1017U) и подобных машинах.

## Установка одной командой

```bash
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/install.sh | bash
```

Скрипт ставит:
- Оболочку (Openbox + лаунчер)
- Все необходимые драйвера и firmware (видео i915/i965, звук, Bluetooth, microcode)
- Оптимизацию (TLP, zram, swappiness, отключение лишнего)
- Автозапуск и автологин

## Оптимизация отдельно

```bash
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/optimize.sh | bash
```

## Возможности оболочки
- YouTube, Кинопоиск, Яндекс Музыка, бесплатное онлайн ТВ, VLC
- Магазин приложений (установка пакетов из лаунчера)
- 4 темы: dark, neon, warm, minimal
- Настройки темы, колонок, браузера
- Управление стрелками + Enter (идеально для Bluetooth-клавиатуры)

## Ручной запуск

```bash
tvbox
# или
startx
```

После установки перезагрузись.
