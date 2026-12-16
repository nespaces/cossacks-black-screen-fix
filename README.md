# Cossacks black screen fix for Windows

[Download ZIP](https://github.com/nespaces/cossacks-black-screen-fix/archive/refs/heads/main.zip) · [По-русски](#русский) · [Report a result](https://github.com/nespaces/cossacks-black-screen-fix/issues)

For classic DMCR games that start with a black screen. Requires Windows PowerShell 5.1, internet access and a writable game folder containing **both dmcr.exe and the original mdraw.dll**.

| Game | Steam | GOG |
| --- | --- | --- |
| Cossacks: The Art of War | Main menu verified on RTX 4070 | Untested |
| Cossacks: Back to War | Unsupported (build 2684) | Untested |
| Cossacks: European Wars | Main menu verified (2686) | Untested |
| American Conquest | Main menu verified (25924) | Untested |
| American Conquest: Fight Back | Main menu verified (25925) | Untested |

Steam tests on one RTX 4070 PC used manual installation for The Art of War and the published fix.ps1 for the other three successful launches. Only The Art of War had a confirmed black screen before installation. **Back to War** uses bin/csemu.dll. Adding ddraw.dll caused a display error. Replacing csemu.dll caused a missing mciSendCommandA entry point. Leave the original file in place. Gameplay and multiplayer have not been tested. Other editions can have a different file layout. If either required file is missing, stop. Do not rename unrelated files.

## Install

1. Close all DMCR games. Open the installation folder using Steam → Manage → Browse local files, or GOG Galaxy → Manage installation → Show folder.
2. Extract the ZIP. Copy **Install.cmd**, **Restore.cmd** and **fix.ps1** together next to dmcr.exe. Keep the original DLL in place.
3. Double-click **Install.cmd**. Wait for “Installed”, then launch normally. Black side bars preserve the original aspect ratio.
4. To undo, close the game and run **Restore.cmd**. The old DLL returns and the INI is kept as ddraw.ini.saved-… . Restore before verifying game files or applying another graphics patch.

If another wrapper or backup is detected, installation stops. Keep your backup. If the store replaced the patched DLL, restore will refuse to overwrite it. The launchers use a process-only execution policy override for the local script. Review the three files before running them. No system-wide setting is changed.

## What changes

The installer downloads [cnc-ddraw v7.1.0.0](https://github.com/FunkyFr3sh/cnc-ddraw/releases/tag/v7.1.0.0), checks SHA-256 for the ZIP and DLL, backs up mdraw.dll as mdraw.dll.original and installs the upstream ddraw.dll under the name **mdraw.dll** that this game loads. It adds these settings to the existing [DMCR] section of ddraw.ini for borderless fullscreen with aspect ratio preservation.

```ini
[DMCR]
windowed=true
fullscreen=true
maintas=true
```

Keep the other upstream profile entries. No game executables, proprietary DLLs or third-party binaries are distributed here. Credit to [cnc-ddraw contributors](https://github.com/FunkyFr3sh/cnc-ddraw) and [PCGamingWiki](https://www.pcgamingwiki.com/wiki/Cossacks:_The_Art_of_War) for the compatibility workaround.

## Русский

**Скачать [ZIP с исправлением](https://github.com/nespaces/cossacks-black-screen-fix/archive/refs/heads/main.zip)**. В Steam-версии «Казаки: Последний довод королей» (The Art of War) после ручной замены библиотеки появилось главное меню. После установки через fix.ps1 главное меню также открылось в European Wars, American Conquest и Fight Back. **Back to War (Steam, сборка 2684) не поддерживается. Не заменяй csemu.dll.** Карты, сетевую игру и версии GOG не проверяли.

1. Закрой игру. Открой папку установки через Steam или GOG. Нужны оба файла **dmcr.exe** и **mdraw.dll**. Если одного нет, эта инструкция не подходит.
2. Распакуй архив. Скопируй **Install.cmd**, **Restore.cmd** и **fix.ps1** в папку рядом с dmcr.exe.
3. Запусти **Install.cmd**. Нужен интернет для загрузки cnc-ddraw. После сообщения «Installed» запускай игру как обычно. Полосы по бокам сохраняют пропорции картинки.
4. Для отката закрой игру и запусти **Restore.cmd**. Он вернёт оригинал из mdraw.dll.original и сохранит настройки отдельным файлом. Сделай это до проверки файлов в Steam или GOG.

Если уже есть резервная копия или другой графический патч, установка остановится. Не удаляй резервную копию. Перед запуском можно проверить код всех трёх файлов. Разрешение на выполнение скрипта действует только в запущенном процессе PowerShell.

[Сообщи о результате](https://github.com/nespaces/cossacks-black-screen-fix/issues) — укажи игру, магазин, версию Windows, видеокарту и удалось ли открыть меню и начать партию. Не прикладывай файлы игры.

## Back to War — Steam build 2684

**No reliable fix confirmed.** The installer now stops in both the Steam game folder and its bin subfolder. Keep the original csemu.dll.

| Test on Windows with RTX 4070 | Result |
| --- | --- |
| cnc-ddraw 7.1.0.0 with GDI and resolutions=0 | Loading error for 1024×768×8 |
| DDrawCompat 0.7.2 placed in bin | Same error. No log confirming it loaded |
| Windows 7 compatibility on csbtw.exe | Black screen |
| 16-bit color or 256 colors with fullscreen optimizations disabled on dmcr.exe | Black screen |
| 256 colors alone on dmcr.exe | 0/3 usable launches. The menu appeared once, but the mouse cursor was unresponsive. Two black screens |

The last test used Properties → Compatibility → Reduced color mode → 8-bit (256) color on bin/dmcr.exe. The installer leaves these settings alone. If testing manually, record the original setting and restore it afterward. Please report repeat launches and whether a map loads.

**Back to War в Steam.** В режиме 256 цветов для bin/dmcr.exe ни один из трёх запусков не позволил начать игру. Один раз появилось меню, но курсор не реагировал. Дважды экран остался чёрным. Установщик распознаёт игру и завершается без изменений. Не заменяй csemu.dll.
