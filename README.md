# Cossacks black screen fix for Windows

[Download ZIP](https://github.com/nespaces/cossacks-black-screen-fix/archive/refs/heads/main.zip) · [По-русски](#русский) · [Report a result](https://github.com/nespaces/cossacks-black-screen-fix/issues)

**Back to War 1.35 (Steam)** — launch **bin/dmcr.exe directly** after installation. The Steam launcher csbtw.exe left a splash screen over the menu in our test.

| Game | Steam test on one RTX 4070 PC | GOG |
| --- | --- | --- |
| Cossacks: Back to War 1.35 | Mouse and map confirmed by player (build 2684) | Untested |
| Cossacks: The Art of War | Main menu verified | Untested |
| Cossacks: European Wars | Main menu verified (2686) | Untested |
| American Conquest | Main menu verified (25924) | Untested |
| American Conquest: Fight Back | Main menu verified (25925) | Untested |

Multiplayer, long sessions and repeated map loads remain untested. The Back to War play test used a manual installation. The installer reproduced the DLL hashes and windowed settings in a separate test folder. Installation and rollback were tested for both layouts.

## Install

Requires Windows PowerShell 5.1, internet access and a writable game folder.

1. Close the games. In Steam choose Manage → Browse local files.
2. Extract the ZIP somewhere separate. Copy **Install.cmd**, **Restore.cmd**, **fix.ps1** and **btw-bridge.dll** together into the game folder. For Back to War use the folder containing bin or bin itself. For other games use the folder containing dmcr.exe and the original mdraw.dll.
3. Run **Install.cmd** and wait for “Installed”. For Back to War open **bin/dmcr.exe** in File Explorer. Other games start as usual.
4. To undo, close the game and run **Restore.cmd** before verifying game files or installing another patch. It restores the original DLL, removes the Back to War ddraw.dll and saves ddraw.ini as ddraw.ini.saved-… .

If the installer detects an existing backup or graphics wrapper, keep the backup and check which patch is installed. The launchers set PowerShell execution policy for their own process only. Review the scripts before running.

## What changes

Both paths download [cnc-ddraw 7.1.0.0](https://github.com/FunkyFr3sh/cnc-ddraw/releases/tag/v7.1.0.0) and verify SHA-256 for the ZIP and DLL. Both use the upstream DMCR profile with windowed=true and maintas=true.

- **Back to War** checks the original csemu.dll hash, renames it to csemu.dll.original, copies btw-bridge.dll to csemu.dll and installs cnc-ddraw as ddraw.dll with fullscreen=false. The bridge forwards DirectDrawCreate to ddraw and multimedia calls to Windows winmm. Simply renaming cnc-ddraw to csemu.dll omits the audio functions required at startup.
- **Other games** keep mdraw.dll.original and load cnc-ddraw under the name mdraw.dll with fullscreen=true for borderless fullscreen.

The original dmcr.exe stays intact. No game binaries are included. The bundled 2 KiB bridge is an x86 export table with no entry point. Its source is [csemu.def](csemu.def). With Zig 0.13.0 on PATH, run [build.ps1](build.ps1) in a separate source checkout to produce csemu.dll. Build timestamps may change the hash. The installer pins the tested binary.

Thanks to [cnc-ddraw contributors](https://github.com/FunkyFr3sh/cnc-ddraw) and [PCGamingWiki](https://www.pcgamingwiki.com/wiki/Cossacks:_The_Art_of_War).

## Русский

**«Казаки: Снова война» 1.35 из Steam** — после установки запускай **bin\dmcr.exe** напрямую. При запуске через csbtw.exe заставка оставалась поверх меню. В оконном режиме при прямом запуске игрок подтвердил работу мыши и загрузку карты. В остальных играх из таблицы проверено главное меню. GOG и сетевую игру пока не проверяли.

1. Закрой игры. В Steam открой «Управление» → «Просмотреть локальные файлы».
2. [Скачай ZIP](https://github.com/nespaces/cossacks-black-screen-fix/archive/refs/heads/main.zip) и распакуй отдельно. Скопируй **Install.cmd**, **Restore.cmd**, **fix.ps1** и **btw-bridge.dll** в папку игры. Для Back to War подходит корень игры или bin. Для остальных игр нужна папка с dmcr.exe и оригинальной mdraw.dll.
3. Запусти **Install.cmd**. Дождись «Installed». Для загрузки cnc-ddraw нужен интернет. В Back to War открывай **bin\dmcr.exe**, остальные игры запускай как обычно.
4. Для отката закрой игру и запусти **Restore.cmd** до проверки файлов в Steam. Скрипт вернёт оригинальную библиотеку и сохранит настройки отдельным файлом.

Не удаляй резервную копию csemu.dll.original или mdraw.dll.original. Если установлен другой графический патч, сначала проверь его инструкцию по откату. Установщик не меняет dmcr.exe.

[Сообщить о результате](https://github.com/nespaces/cossacks-black-screen-fix/issues) — укажи версию игры, магазин, Windows, видеокарту, работает ли мышь и загрузилась ли карта.
