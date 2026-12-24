# Changelog

## Unreleased
- Fix: Holy Shock and Penance used their damage values to calculate healing. Both now use their healing amounts for averages, efficiency, and rank comparisons.
- Fix: Penance now counts all three heals, including the one at the start of the channel. The tooltip shows the initial heal separately from the two later ticks (e.g. "252 direct + 504 over 2 s").

## 1.3.2
- Fix: totems were read as heals because of "5 health" in their text (Magma Totem showed "Avg healing"). Now Magma Totem shows its damage and Healing Stream Totem its healing over the full duration.
- Fix: a duration written before the amount ("for 20 sec that causes 35 damage every 2 seconds") now counts, so the total covers the whole duration instead of showing "per tick, duration unknown".

## 1.3.1
- Fix: the tooltip lines sometimes did not show in combat. Values the client hides in combat are skipped, the spellbook rank list is only rebuilt out of combat, and the last good result per spell (prefilled for all spellbook spells) is used when a combat read fails.
- New: `/se errors` lists recorded errors, `/se errors clear` clears them.

## 1.3.0
- All tooltip lines and chat messages are in English.

## 1.2.0
- Damage over time shows the total over the full duration, also for "every N sec" tick wording; the duration is shown.

## 1.1.0
- Each value shows the change against the previous known rank of the spell.

## 1.0.0
- First release: average damage/healing, per mana and per second of cast time in spell tooltips.
