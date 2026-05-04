function onExtendedOpcode(cid, opcode, buffer)

 if opcode == 10 then
    local json_status, json_data =
    pcall(
    function()
      return json.decode(buffer)
    end
  )
  if not json_status then
    print("SHOP json error: " .. json_data)
    return false
  end

  local action = json_data["action"]
  local data = json_data["data"]
  if not action or not data then
    return false
  end

local target = getPlayerGUIDByName(data, true)
local pid = getPlayerByGUID(target)
local s = getPlayerStamina(pid) / 60
local cfg = {}
cfg.refuel = 42
cfg.full = 40
if (s >= cfg.full and getPlayerPremiumDays(pid) >= 1)then
exp_rate = "" .. (getPlayerRates(pid)[SKILL__LEVEL]+0.5)*100 .. "%"
elseif (s < cfg.full and getPlayerPremiumDays(pid) >= 1) then
exp_rate = "" .. getPlayerRates(pid)[SKILL__LEVEL]*100 .. "%"
elseif ((s < cfg.full or s >= cfg.full) and getPlayerPremiumDays(pid) <= 0) then
exp_rate = "" .. getPlayerRates(pid)[SKILL__LEVEL]*100 .. "%"
end

local need_exp = getExperienceForLevel(getPlayerLevel(pid) + 1) - getPlayerExperience(pid)
local lvl_precent = 100 - (getPlayerExperience(pid) / getExperienceForLevel(getPlayerLevel(pid) + 1) * 100)

if getPlayerGuildId(pid) > 0 then
   guild_name = getPlayerGuildName(pid) 
 else
   guild_name = "None"
end

function GetShaderByName(Shader)
  local ret = ""
  local setname = getCreatureOutfit(pid).lookShader
  if setname == nil then
setname = 0
 end
if(setname == 1) then ret = "White Rage" elseif(setname == 2) then ret = "Green Rage"
elseif(setname == 3) then ret = "Red Rage" elseif(setname == 4) then ret = "Black Rage"
elseif(setname == 5) then ret = "sun" elseif(setname == 6) then ret = "cosmos"
elseif(setname == 6) then ret = "cosmos" elseif(setname == 7) then ret = "blood"
elseif(setname == 8) then ret = "Night" elseif(setname == 9) then ret = "Blue Galaxy" elseif(setname == 10) then ret = "Retro"
elseif(setname == 11) then ret = "Galaxy Colors" elseif(setname == 12) then ret = "Shimmering" elseif(setname == 13) then ret = "Drunk"
elseif(setname == 14) then ret = "stars" elseif(setname == 15) then ret = "gold" elseif(setname == 16) then ret = "rainbow"
elseif(setname == 17) then ret = "static" elseif(setname == 18) then ret = "purplesky" elseif(setname == 19) then ret = "camouflage"
elseif(setname == 20) then ret = "ice" elseif(setname == 21) then ret = "purpleneon" elseif(setname == 22) then ret = "glitch"
elseif(setname == 23) then ret = "Galaxy" elseif(setname == 24) then ret = "Circle Shine"
  end
return ret
end

--function getPlayerLevelPercent(pid)
  --local level = getPlayerLevel(pid)
  --local experience = getPlayerExperience(pid)
  --local experienceNeeded = getExperienceForLevel(level+1)
  --local experienceThisLevel = experience - getExperienceForLevel(level)
  --local experiencePercent = (experienceThisLevel / (experienceNeeded - getExperienceForLevel(level))) * 100
  --return experiencePercent
--end

local function doPlayergetwandskills(pid)
  local cur_skill = getPlayerSkillLevel(pid, SKILL_CLUB)
  local cur_skill_tries = getPlayerSkillTries(pid, SKILL_CLUB)
  local skill_tries_next = getPlayerRequiredSkillTries(pid, SKILL_CLUB, cur_skill + 1)
  local current_percent = (cur_skill_tries / skill_tries_next) * 100
    return current_percent
end

local function doPlayergetmeleeskills(pid)
  local cur_skill = getPlayerSkillLevel(pid, SKILL_SWORD)
  local cur_skill_tries = getPlayerSkillTries(pid, SKILL_SWORD)
  local skill_tries_next = getPlayerRequiredSkillTries(pid, SKILL_SWORD, cur_skill + 1)
  local current_percent = (cur_skill_tries / skill_tries_next) * 100
    return current_percent
end

local function doPlayergetdisskills(pid)
  local cur_skill = getPlayerSkillLevel(pid, SKILL_DISTANCE)
  local cur_skill_tries = getPlayerSkillTries(pid, SKILL_DISTANCE)
  local skill_tries_next = getPlayerRequiredSkillTries(pid, SKILL_DISTANCE, cur_skill + 1)
  local current_percent = (cur_skill_tries / skill_tries_next) * 100
    return current_percent
end

local function doPlayergetshildskills(pid)
  local cur_skill = getPlayerSkillLevel(pid, SKILL_SHIELD)
  local cur_skill_tries = getPlayerSkillTries(pid, SKILL_SHIELD)
  local skill_tries_next = getPlayerRequiredSkillTries(pid, SKILL_SHIELD, cur_skill + 1)
  local current_percent = (cur_skill_tries / skill_tries_next) * 100
    return current_percent
end

 local function getmagiclevel(pid)
        local total = 0
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
                local item = getPlayerSlotItem(pid, i)
        if item.itemid > 0 then
            local value = getItemAttribute(item.uid, "magiclevel") or 0 
             local value1 = getItemInfo(item.itemid).abilities.magiclevelpoints 
            if value ~= nil then
            total = total + value + value1
            end
        end
    end
  return total
end

local info = {
items = {
  {"slot1", "head", getitemshead(pid)},
  {"slot4", "body", getitemsarmor(pid)},
  {"slot7", "legs", getitemslegs(pid)},
  {"slot8", "feet", getitemsfeet(pid)},
  {"slot2", "neck", getitemsamulet(pid)},
  {"slot6", "left-hand", getitemsleft(pid)},
  {"slot9", "finger", getitemsring(pid)},
  {"slot3", "back", getitemsbackback(pid)},
  {"slot5", "right-hand", getitemsright(pid)},
  {"slot10", "ammo", getitemsammo(pid)}
},

basics = {
  name = getCreatureName(pid),
  vocation = getVocationInfo(getPlayerVocation(pid)).name,
  guild = guild_name,
  talent = getPlayerStorageValue(pid, PlayerStorageKeys.attribute_points_storage)
},

stats = {
  health = getCreatureHealth(pid),
  maxHealth =getCreatureMaxHealth(pid),
  mana = getCreatureMana(pid),
  maxMana = getCreatureMaxMana(pid),
  outfit = {
   type = getCreatureOutfit(pid).lookType,
   head = getCreatureOutfit(pid).lookHead,
   body = getCreatureOutfit(pid).lookBody,
   legs = getCreatureOutfit(pid).lookLegs,
   feet = getCreatureOutfit(pid).lookFeet,
   addons = getCreatureOutfit(pid).lookAddons,
   mount = getCreatureOutfit(pid).lookMount,
   aura = getCreatureOutfit(pid).lookAura,
   wings = getCreatureOutfit(pid).lookWings,
   shader = GetShaderByName(Shader)
  }
},

talents = {
  {"DI", getPlayerTotalDamageIncrea(pid)},
  {"DR", getPlayerTotalDamageReduction(pid)},
  {"CD", getPlayerTotalCriticalHitDamege(pid)},
  {"DP", getPlayerTotalDamagePenetrate(pid)},
  --{"HL", getPlayerTotalHealingIncreace(pid)},
  {"AS", getPlayerTotalAttackSpeed(pid)},
  {"MHP", getPlayerTotalMaxHealth(pid)},
  {"MMP", getPlayerTotalMaxMana(pid)},
  {"CC", getPlayerTotalCriticalHitChance(pid)},
  {"HE", getPlayerTotalLifeLeech(pid)},
  {"ME", getPlayerTotalManaleech(pid)},
  {"HR", getPlayerTotalManaPerSecond(pid)},
  {"MR", getPlayerTotalHealthPerSecond(pid)}
},

skills = {
  {"skill8", getPlayerMagLevel(pid, true)+getmagiclevel(pid), getPlayerMagLevelPercent(pid)},
  {"skill1", getPlayerSkillLevel(pid, SKILL_CLUB), doPlayergetwandskills(pid)},
  {"skill3", getPlayerSkillLevel(pid, SKILL_SWORD), doPlayergetmeleeskills(pid)},
  {"skill5", getPlayerSkillLevel(pid, SKILL_DISTANCE), doPlayergetdisskills(pid)},
  {"skill6", getPlayerSkillLevel(pid, SKILL_SHIELD), doPlayergetshildskills(pid)},
  {"Level", getPlayerLevel(pid), getPlayerLevelPercent(pid)}
},

  stamina = getPlayerStamina(pid),
  bank = getPlayerBalance(pid),
  expRate = {"expRate", exp_rate},
  exp = {"exp", getPlayerExperience(pid)}
}
if action == "inspect" then
  if(isPlayer(pid)) then
--[[for _ in pairs(info.stats.outfit) do
    print(_)
end]]--
  doSendPlayerExtendedOpcode(cid,10, json.encode({action = "stats", data = info})) 
end
end
end --end code 105
return true
  end