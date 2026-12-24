-- Run from the addon directory with: lua tests/Parser.lua
local parser = dofile("Parser.lua")

local shock = parser.Parse("Blasts the target with Holy energy, causing 451 to 480 Holy damage to an enemy, " ..
  "or 1,125 to 1,194 healing to an ally.")
assert(shock.heal.found and shock.heal.direct == 1159.5, "Holy Shock should average the healing range")
assert(not shock.damage.found, "The alternate damage must not take precedence in the tooltip")

local penance = parser.Parse("Launches a volley of holy light at the target, causing 42 Holy damage to an enemy, " ..
  "or 252 healing to an ally, instantly and every 1 sec for 2 sec.")
assert(penance.heal.direct == 252 and penance.heal.periodic == 504, "Penance should show one direct heal and two later ticks")
assert(penance.heal.duration == 2 and not penance.damage.found, "Penance should show healing over a 2 second channel")

local periodic = parser.Parse("Heals an ally for 252 every 1 sec for 2 sec.")
assert(periodic.heal.direct == 0 and periodic.heal.periodic == 504, "Ordinary periodic healing should not gain an initial tick")

local fire = parser.Parse("Consumes the enemy in holy flames that cause 48 to 60 Holy damage " ..
  "and an additional 20 Holy damage over 10 sec.")
assert(fire.damage.direct == 54 and fire.damage.periodic == 20 and fire.damage.duration == 10,
  "Holy Fire should keep its explicit direct and periodic amounts")

local heal = parser.Parse("Heals a friendly target for 47 to 58 and another 98 over 21 sec.")
assert(heal.heal.direct == 52.5 and heal.heal.periodic == 98, "Direct and periodic healing should both count")

local hit = parser.Parse("Blasts the target for 451 to 480 Holy damage.")
assert(hit.damage.direct == 465.5 and not hit.heal.found, "Holy damage alone should remain damage")
