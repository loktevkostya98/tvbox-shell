# TVBox Shell

Лёгкая полноэкранная оболочка для ТВ-бокса на старом железе (Python + GTK4 + Openbox).

## Установка одной командой

```bash
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/install.sh | bash
```

Скрипт ставит:
- Лаунчер + зависимости
- Драйвера (видео, звук, Bluetooth, firmware)
- Оптимизацию (TLP, zram, swappiness)
- Автозапуск оболочки
- Автологин в LightDM

## Оптимизация отдельно

```bash
curl -fsSL https://raw.githubusercontent.com/loktevkostya98/tvbox-shell/main/optimize.sh | bash
```

## Возможности оболочки
- YouTube, Кинопоиск, Яндекс Музыка, бесплатное онлайн ТВ, VLC
- 4 темы: dark, neon, warm, minimal
- Настройки темы, колонок, браузера
- Управление стрелками + Enter

## Ручной запуск

```bash
tvbox
```
