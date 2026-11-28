-- companion-party-overhaul 3.15.0: the Wizard's ground commands (db/skill_db.yml
-- 3530-3535, TargetType Ground). You press one, the game shows its own placement
-- cursor, you click a cell. Here: that cell is kept for the script ("cmd.ground" in the
-- character's mod store: "<order>:<x>:<y>") and the skill itself stops (no SP, no
-- effect). client/index.js sends "@clcmd <order> ground" right after the click;
-- npc/companion_commands.txt reads the cell and has the Wizard walk in and cast there.

local ORDERS = {
  CPO_STORMGUST = "stormgust",
  CPO_LOV = "lov",
  CPO_METEOR = "meteor",
  CPO_QUAGMIRE = "quagmire",
  CPO_FIREWALL = "firewall",
  CPO_ICEWALL = "icewall",
  CPO_HEAVENSDRIVE = "heavensdrive",
  CPO_THUNDERSTORM = "thunderstorm",
}

for name, order in pairs(ORDERS) do
  skill(name, {
    custom = true,
    before_cast = function(c)
      if c.caster and c.x and c.y then
        store.char(c.caster).set("cmd.ground", order .. ":" .. tostring(c.x) .. ":" .. tostring(c.y))
      end
      return false
    end,
  })
end
