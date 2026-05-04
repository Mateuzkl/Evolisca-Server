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
local need_exp = getExperienceForLevel(getPlayerLevel(pid) + 1) - getPlayerExperience(pid)
local lvl_precent = 100 - (getPlayerExperience(pid) / getExperienceForLevel(getPlayerLevel(pid) + 1) * 100)

if getPlayerGuildId(pid) > 0 then
   guild_name = getPlayerGuildName(pid) 
 else
   guild_name = "None"
end

if getPlayerPremiumDays(pid) > 0 then
   premium_stat = "Yes" 
 else
   premium_stat = "No"
end

if getAccountStorageValue(getPlayerAccountId(pid), 678666) > os.time(t) then
   golden_account_stat = "Yes" 
 else
   golden_account_stat = "No"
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

local function doPlayergetcraftkills(pid)
  local cur_skill = getPlayerSkillLevel(pid, SKILL_FIST)
  local cur_skill_tries = getPlayerSkillTries(pid, SKILL_FIST)
  local skill_tries_next = getPlayerRequiredSkillTries(pid, SKILL_FIST, cur_skill + 1)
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

local function getAllItemsInside(self)
    local itemList = {}
    if isContainer(self) then
        local size = getContainerSize(self)
        for slot=0, size-1 do
			local item = getContainerItem(self, slot)
            itemList[#itemList+1] = item.clientId
        end
    end
    return itemList
end

local function getCharmsBag(cid)
	local charmsBag = getPlayerSlotItem(cid, 11).uid
	local ret = {}
	if charmsBag then
		if isContainer(charmsBag) then
			return getAllItemsInside(charmsBag)
		end
	end
	return 0
end
local stun_chance =  getPlayerStorageValue(pid, PlayerStorageKeys.stun_chance_talent)*0.30 
local mana_rune_increase = getPlayerManaRuneIncrease(pid)*30 
local healin_rune_increase =getPlayerHealingRuneIncrease(pid)*30
local totale_reduction_number = 0
local totale_increase_number = 0
if (getPlayerVocation(pid) == 1 or getPlayerVocation(pid) == 2 or getPlayerVocation(pid) == 5 or getPlayerVocation(pid) == 6 or getPlayerVocation(pid) == 9 or getPlayerVocation(pid) == 10) then
totale_reduction_number = 350
elseif (getPlayerVocation(pid) == 3 or getPlayerVocation(pid) == 7 or getPlayerVocation(pid) == 11) then
  totale_reduction_number = 300
elseif (getPlayerVocation(pid) == 4 or getPlayerVocation(pid) == 8 or getPlayerVocation(pid) == 12) then
  totale_reduction_number = 250
end

if (getPlayerVocation(pid) == 1 or getPlayerVocation(pid) == 2 or getPlayerVocation(pid) == 5 or getPlayerVocation(pid) == 6 or getPlayerVocation(pid) == 9 or getPlayerVocation(pid) == 10) then
totale_increase_number = 200
elseif (getPlayerVocation(pid) == 3 or getPlayerVocation(pid) == 7 or getPlayerVocation(pid) == 11) then
  totale_increase_number = 250
elseif (getPlayerVocation(pid) == 4 or getPlayerVocation(pid) == 8 or getPlayerVocation(pid) == 12) then
  totale_increase_number = 320
end

function getFormattedMoney(value)
  local valueText = ""
  if value < 1000 then
    valueText = valueText..value
  else
  if value >= 10 ^ 9 then
   valueText = valueText..string.format("%.1fkkk", value / 10 ^ 9)
  elseif value >= 10 ^ 6 then
   valueText = valueText..string.format("%.1fkk", value / 10 ^ 6)
  elseif value >= 10 ^ 3 then
   valueText = valueText..string.format("%.1fk", value / 10 ^ 3)
  else
   valueText = " invalid."
  end
  end
 return ""..valueText
end

function comma_value(amount)
  local formatted = amount
  while true do  
    formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
    if (k==0) then
      break
    end
  end
  return formatted
end
local mana_rune_increase = getPlayerManaRuneIncrease(pid)*30 
local healin_rune_increase =getPlayerHealingRuneIncrease(pid)*30
local atack_speed = getPlayerAttackSpeed(pid)*100 /1000

--local totale_reduction = math.round(math.abs((getPlayerDamageReduction(pid) * 100) / totale_reduction_number), 1)
--local totale_increase = math.round(math.abs((getPlayerDamageIncrease(pid) * 100) / totale_increase_number), 1)
  local reduction = getPlayerDamageReduction(pid)
  local increase = getPlayerDamageIncrease(pid)
  if isDruid(pid) then
	reduction = reduction
  elseif isPaladin(pid) then
	increase = increase
  elseif isKnight(pid) then
	increase = increase
  elseif isSorcerer(pid) then
	increase = increase
  end
local info = {
  charms = getCharmsBag(pid),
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
      birds = getCreatureOutfit(pid).lookBirds,
      shader = GetShaderByName(Shader)
    }
  },
 
  talents = {
    {"DI", increase},
    {"DR", reduction},
    {"CD", getPlayerCriticalHitDamage(pid)},
    {"DP", getPlayerDamagePenetration(pid)},
    {"Do", getPlayerDodge(pid)},
    {"Wa", getPlayerMoreWeaponAttack(pid)},
    {"AS", atack_speed},
    {"MHP", getPlayerTotalMaxHealth(pid)},
    {"MMP", getPlayerTotalMaxMana(pid)},
    {"CC", getPlayerCriticalHitChance(pid)},
    {"HE", string.format("%.1f", getPlayerLifeLeechAmount(pid)/30)},
    {"ME", string.format("%.1f", getPlayerManaLeechAmount(pid)/30)},
    {"HR", getPlayerTotalManaPerSecond(pid)+getplayermanaregcharm(pid, true)},
    {"MR", getPlayerTotalHealthPerSecond(pid)+getplayerhpregcharm(pid, true)},
    {"MRI", mana_rune_increase},
    {"HRI", healin_rune_increase},
    {"LU", getPlayerLuck(pid)},
    {"MC", getPlayerManaCostReduction(pid)},
    {"BST", getPlayerStorageValue(pid, PlayerStorageKeys.mods_spell_time)},
    {"BSA", getPlayerStorageValue(pid, PlayerStorageKeys.mods_spell_damage_amount)},
    {"ST", stun_chance}
  },

  skills = {
    {"skill8", getPlayerMagLevel(pid, true)+getmagiclevel(pid)+getplayermaglevelcharm(pid, true), getPlayerMagLevelPercent(pid)},
    {"skill1", getPlayerSkillLevel(pid, SKILL_FIST), doPlayergetcraftkills(pid)},
    {"skill3", getPlayerSkillLevel(pid, SKILL_SWORD), doPlayergetmeleeskills(pid)},
    {"skill5", getPlayerSkillLevel(pid, SKILL_DISTANCE), doPlayergetdisskills(pid)},
    {"skill6", getPlayerSkillLevel(pid, SKILL_SHIELD), doPlayergetshildskills(pid)},
    {"Level", getPlayerLevel(pid), getPlayerLevelPercent(pid)}
  },

  charInfo = {
        {"Experience:", comma_value(getPlayerExperience(pid))},
        {"EXP Rate:", getPlayerExpRate(pid)*100 .. "%"},
        {"Bank Balance:", getFormattedMoney(getPlayerBalance(pid))},
        {"Talent Points", getPlayerStorageValue(pid, PlayerStorageKeys.attribute_points_total_storage)},
        {"Premium Account:", premium_stat},
        {"Golden Account:", golden_account_stat}
    },

  stamina = getPlayerStamina(pid),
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