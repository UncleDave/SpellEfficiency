-- Run from the addon directory with: lua tests/Parser.lua
local parser = dofile("Parser.lua")

local shock = parser.Parse("Blasts the target with Holy energy, causing 451 to 480 Holy damage to an enemy, " ..
  "or 1,125 to 1,194 healing to an ally.")
assert(shock.heal.found and shock.heal.direct == 1159.5, "Holy Shock should average the healing range")
assert(not shock.damage.found, "The alternate damage must not take precedence in the tooltip")

local penance = parser.Parse("Launches a volley of holy light at the target, causing 42 Holy damage to an enemy, " ..
  "or 252 healing to an ally, instantly and every 1 sec for 2 sec.")
assert(penance.heal.periodic == 756 and penance.heal.direct == 0, "Penance should heal at 0, 1 and 2 seconds")
assert(penance.heal.duration == 2 and not penance.damage.found, "Penance should show healing over a 2 second channel")

local periodic = parser.Parse("Heals an ally for 252 every 1 sec for 2 sec.")
assert(periodic.heal.periodic == 504, "Ordinary periodic healing should not gain an initial tick")

local heal = parser.Parse("Heals a friendly target for 47 to 58 and another 98 over 21 sec.")
assert(heal.heal.direct == 52.5 and heal.heal.periodic == 98, "Direct and periodic healing should both count")

local hit = parser.Parse("Blasts the target for 451 to 480 Holy damage.")
assert(hit.damage.direct == 465.5 and not hit.heal.found, "Holy damage alone should remain damage")
