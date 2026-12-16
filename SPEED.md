# Optional single-player speed control / Настройка скорости

Close the game. Extract Speed.cmd and speed.ps1 next to dmcr.exe and mode.dat (Steam Back to War uses bin). Run Speed.cmd. Start with 1, then try 2 or 3 if the game still runs too fast. Choose 0 to restore the original speed. The graphics installer and Restore.cmd leave speed alone.

| Choice | Native Game Mode | Game Speed setting in mode.dat |
| --- | --- | --- |
| 1 | Slow Mode, mild | 20 |
| 2 | Slow Mode, medium | 35 |
| 3 | Slow Mode, slower | 50 |
| 0 | Restore | Original values |

These values are presets, not percentages or FPS targets. Fine-tune in Options → Game Speed. The tool changes fields 7 and 9 only. Keep mode.dat.speed-original until you restore. The last file before a change is also saved as mode.dat.speed-previous. If needed, close the game and copy the original backup over mode.dat to revert all settings. Avoid changing speed for network play.

The Art of War 1.30 (GOG) options screen confirmed Slow Mode and a lower speed slider. All three presets and byte-for-byte rollback were tested on copies of the ten Steam/GOG settings files listed in the README. Actual match pacing needs testing for each title. American Conquest presets are experimental. The script uses Windows PowerShell 5.1 with a process-only execution policy override.

## Русский

Закрой игру. Распакуй Speed.cmd и speed.ps1 рядом с dmcr.exe и mode.dat. Для Steam Back to War это папка bin. Запусти Speed.cmd. Выбери 1 для лёгкого замедления, 2 для среднего или 3 для более сильного. Для возврата исходной скорости выбери 0. Графический фикс устанавливается и удаляется отдельно.

Скрипт включает штатный Slow Mode и меняет Game Speed. Точную скорость можно подобрать в настройках игры. Числа в таблице не обозначают проценты или FPS. Сохрани mode.dat.speed-original до отката. При выборе 0 скрипт вернёт только два параметра скорости, сохранив остальные текущие настройки. Для полного возврата всех настроек можно вручную скопировать исходную резервную копию поверх mode.dat при закрытой игре.

Режим и ползунок проверены в меню GOG The Art of War 1.30. На копиях файлов десяти установок Steam и GOG проверены три варианта и точный откат. Темп партии во всех играх не проверялся. Для American Conquest режим экспериментальный. Используй в одиночной игре.
