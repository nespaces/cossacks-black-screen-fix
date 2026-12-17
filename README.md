# Cossacks black screen fix for Windows (Relevant 16.12.2026)

[Download ZIP](https://github.com/nespaces/cossacks-black-screen-fix/releases/download/v1.0.0/Black-Screen-Fix-v1.0.0.zip) · [По-русски](#русский) · [Report a result](https://github.com/nespaces/cossacks-black-screen-fix/issues)

**Installation for all five games** — extract either release ZIP directly into the main game folder. Both tools find **bin** automatically.

**Launching Back to War 1.35 (Steam)** — open **bin/dmcr.exe directly** after installation. The Steam launcher csbtw.exe left a splash screen over the menu in our test.

| Game | Steam | GOG |
| --- | --- | --- |
| Cossacks: Back to War | 1.35 (Build 2684) · Mouse and map confirmed by player | 1.35 · Player confirmed mouse input and map load in windowed mode |
| Cossacks: The Art of War | 1.30 (Build 2685) · Main menu verified | 1.30 · Mouse opened Single Player. Editor loaded sample.m3d |
| Cossacks: European Wars | 1.15new! (Build 2686) · Main menu verified | 1.15new! · Mouse opened Single Player and reached player selection |
| American Conquest | 1.46+ (Build 25924) · Main menu verified | 1.46+ · In-game map loaded, player confirmed mouse control |
| American Conquest: Fight Back | 1.50 (Build 25925) · Main menu verified | 1.50 · Main menu opened, editor loaded mapa.m3d in windowed mode |

**GOG** — All five games reached the main menu without a black screen when launched directly via **dmcr.exe** in the game folder. All five use mdraw.dll. For the Back to War and Fight Back map tests, we set **fullscreen=false** under **[DMCR]** in ddraw.ini, keeping **windowed=true**. The installer defaults to borderless fullscreen. We did not test the GOG launcher or play a match in European Wars, The Art of War or Fight Back.

Tests ran on one PC with an RTX 4070. Multiplayer, long sessions and repeated map loads remain untested. The Steam Back to War play test used a manual installation. The installer reproduced the DLL hashes and windowed settings in a separate test folder. Installation and rollback were tested for both layouts.

## Optional single-player speed control

[Download Speed Control](https://github.com/nespaces/cossacks-black-screen-fix/releases/download/v1.0.0/Speed-Control-v1.0.0.zip) · [Instructions and test scope](SPEED.md)

Close the game and extract Speed.cmd and speed.ps1 directly into the main game folder. The script finds bin automatically. Run Speed.cmd and try 1 (mild), 2 (medium) or 3 (slower). Choose 0 to restore. This uses native game settings independently of the graphics fix. American Conquest support is experimental.

## Install

Requires Windows PowerShell 5.1, internet access and a writable game folder.

1. Close the games and open the installation folder. In Steam choose Manage → Browse local files.
2. Extract the ZIP contents directly into the main game folder. Keep **Install.cmd** in that folder. Both tools find the **bin** subfolder automatically.
3. Run **Install.cmd** and wait for “Installed”. For Steam Back to War open **bin/dmcr.exe**. For all five GOG games open **dmcr.exe** directly. Other games start as usual.
4. To undo, close the game and run **Restore.cmd** before verifying game files or installing another patch. It restores the original DLL, removes the Steam Back to War ddraw.dll and saves ddraw.ini as ddraw.ini.saved-… .

If the installer detects an existing backup or graphics wrapper, keep the backup and check which patch is installed. The launchers set PowerShell execution policy for their own process only. Review the scripts before running.

## What changes

Both paths download [cnc-ddraw 7.1.0.0](https://github.com/FunkyFr3sh/cnc-ddraw/releases/tag/v7.1.0.0) and verify SHA-256 for the ZIP and DLL. Both use the upstream DMCR profile with windowed=true and maintas=true.

- **Steam Back to War** checks the original csemu.dll hash, renames it to csemu.dll.original, copies btw-bridge.dll to csemu.dll and installs cnc-ddraw as ddraw.dll with fullscreen=false. The bridge forwards DirectDrawCreate to ddraw and multimedia calls to Windows winmm. Simply renaming cnc-ddraw to csemu.dll omits the audio functions required at startup.
- **All five GOG games and other mdraw.dll editions** keep mdraw.dll.original and load cnc-ddraw under the name mdraw.dll with fullscreen=true for borderless fullscreen.

The original dmcr.exe stays intact. No game binaries are included. The bundled 2 KiB bridge is an x86 export table with no entry point. Its source is [csemu.def](csemu.def). With Zig 0.13.0 on PATH, run [build.ps1](build.ps1) in a separate source checkout to produce csemu.dll. Build timestamps may change the hash. The installer pins the tested binary.

Thanks to [cnc-ddraw contributors](https://github.com/FunkyFr3sh/cnc-ddraw) and [PCGamingWiki](https://www.pcgamingwiki.com/wiki/Cossacks:_The_Art_of_War).

## Русский

**Установка для всех пяти игр** — распакуй содержимое выбранного архива прямо в корень игры. Оба скрипта сами найдут **bin**.

**Запуск «Казаков: Снова война» 1.35 из Steam** — после установки запускай **bin\dmcr.exe** напрямую. При запуске через csbtw.exe заставка оставалась поверх меню. В оконном режиме при прямом запуске игрок подтвердил работу мыши и загрузку карты. В остальных Steam-версиях из таблицы проверено главное меню.

**GOG** — все пять игр открыли главное меню без чёрного экрана при прямом запуске **dmcr.exe** из папки игры. Во всех пяти играх используется **mdraw.dll**.

| Игра из GOG | Что проверили |
| --- | --- |
| Back to War 1.35 | Игрок подтвердил загрузку карты и работу мыши в оконном режиме. |
| The Art of War 1.30 | Мышью открыли одиночную игру. В редакторе загрузили карту sample.m3d. |
| European Wars 1.15new! | Мышью открыли одиночную игру и дошли до выбора игрока. |
| American Conquest 1.46+ | Загрузилась игровая карта, игрок подтвердил работу мыши. |
| American Conquest: Fight Back 1.50 | Открыли главное меню и загрузили карту mapa.m3d в редакторе в оконном режиме. |

Для проверки карт в Back to War и Fight Back из GOG в секции **[DMCR]** файла **ddraw.ini** выставили **fullscreen=false** и оставили **windowed=true**. По умолчанию установщик включает полноэкранный режим без рамок. Обычную партию в European Wars, The Art of War и Fight Back, запуск через лаунчер GOG и сетевую игру не проверяли.

### Если игра идёт слишком быстро

[Скачать отдельный архив скорости](https://github.com/nespaces/cossacks-black-screen-fix/releases/download/v1.0.0/Speed-Control-v1.0.0.zip) · [Инструкция и результаты проверки](SPEED.md#русский)

Закрой игру, распакуй Speed.cmd и speed.ps1 прямо в корень игры и запусти Speed.cmd. Скрипт сам найдёт bin. Выбери 1, 2 или 3 для замедления, 0 для отката. Для American Conquest режим экспериментальный. Установка графического фикса не меняет скорость.

### Установка графического фикса

1. Закрой игры. В Steam открой «Управление» → «Просмотреть локальные файлы».
2. [Скачай ZIP](https://github.com/nespaces/cossacks-black-screen-fix/releases/download/v1.0.0/Black-Screen-Fix-v1.0.0.zip) и распакуй содержимое прямо в корень игры. **Install.cmd** должен лежать в этой папке. Оба скрипта сами найдут **bin**.
3. Запусти **Install.cmd**. Дождись «Installed». Для загрузки cnc-ddraw нужен интернет. В Back to War из Steam открывай **bin\dmcr.exe**. Во всех пяти играх из GOG запускай **dmcr.exe** из папки игры.
4. Для отката закрой игру и запусти **Restore.cmd** до проверки файлов в Steam или GOG. Скрипт вернёт оригинальную библиотеку и сохранит настройки отдельным файлом.

Не удаляй резервную копию csemu.dll.original или mdraw.dll.original. Если установлен другой графический патч, сначала проверь его инструкцию по откату. Установщик не меняет dmcr.exe.

[Сообщить о результате](https://github.com/nespaces/cossacks-black-screen-fix/issues) — укажи версию игры, магазин, Windows, видеокарту, работает ли мышь и загрузилась ли карта.
