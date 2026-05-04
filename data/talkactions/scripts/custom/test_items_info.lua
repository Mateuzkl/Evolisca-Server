function onSay(cid, words, param, channel)
    if(param == '') then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "avaible slots {helmet,armor,legs,boots,weapon,shield,amulet,backpack,ring,ammo} ")
        return true
    end

    local t = string.explode(param, ",")
    local ret = RETURNVALUE_NOERROR
    local pos = getCreaturePosition(cid)
  
 
function GetSlotsName(slots)
  local ret = ""
  local setname = t[1]
if(setname == "helmet") then ret = CONST_SLOT_HEAD
elseif(setname == "armor") then ret = CONST_SLOT_ARMOR
elseif(setname == "legs") then ret = CONST_SLOT_LEGS
elseif(setname == "boots") then ret = CONST_SLOT_FEET
elseif(setname == "weapon") then ret = CONST_SLOT_RIGHT
elseif(setname == "shield") then ret = CONST_SLOT_LEFT
elseif(setname == "amulet") then ret = CONST_SLOT_NECKLACE
elseif(setname == "backpack") then ret = CONST_SLOT_BACKPACK
elseif(setname == "ring") then ret = CONST_SLOT_RING
elseif(setname == "ammo") then ret = CONST_SLOT_AMMO
  end
return ret
end

 --[[function getMagicPoints(cid)
    local magicPoints = 0
    local slotItem = getPlayerSlotItem(cid, CONST_SLOT_RING)
    if slotItem.uid > 0  then
        local itemInfo = getItemInfo(slotItem.itemid)
        magicPoints = magicPoints + (itemInfo.abilities.magiclevelpoints or 0)
    end
    return magicPoints
end]]--

local function GetitemInfoBySlot(cid, slot)
local item = 0
if  getPlayerSlotItem(cid, GetSlotsName(slots)).uid > 0 then
   item = getPlayerSlotItem(cid,GetSlotsName(slots))
end
if  getPlayerSlotItem(cid, GetSlotsName(slots)).uid == 0 then
   item = nil
   doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your slot is empty")
   return true
end
function getarmor(cid) local armor = 0 if item.uid > 0 then armor = tonumber(getItemInfo(item.itemid).armor) or 0 end return armor end
function getdef(cid) return tonumber(getItemInfo(item.itemid).defense) or 0 end
function getattack(cid) return tonumber(getItemInfo(item.itemid).attack) or 0 end
function getextraAttack(cid) return tonumber(getItemInfo(item.itemid).extraAttack) or 0 end
function getextraDefense(cid) return tonumber(getItemInfo(item.itemid).extraDefense) or 0 end
function getcriticalhitchance(cid) return tonumber(getItemInfo(item.itemid).criticalhitchance) or 0 end
function getcriticalhitdamage(cid) return tonumber(getItemInfo(item.itemid).criticalhitdamage) or 0 end
function getdamageincrease(cid) return tonumber(getItemInfo(item.itemid).damageincrease) or 0 end
function getdamagereduction(cid) return tonumber(getItemInfo(item.itemid).damagereduction) or 0 end 
function getdamagepenetration(cid) return tonumber(getItemInfo(item.itemid).damagepenetration) or 0 end
function getmoreweaponattack(cid) return tonumber(getItemInfo(item.itemid).moreweaponattack) or 0 end
function gethealingincrease(cid) return tonumber(getItemInfo(item.itemid).healingincrease) or 0 end
function getlifeleech(cid) return tonumber(getItemInfo(item.itemid).lifeleech) or 0 end
function getmanaleech(cid) return tonumber(getItemInfo(item.itemid).manaleech) or 0 end
function getdodge(cid) return tonumber(getItemInfo(item.itemid).dodge) or 0 end
function getattackspeed(cid) return tonumber(getItemInfo(item.itemid).attackspeed) or 0 end
function getspeed(cid) return tonumber(getItemInfo(item.itemid).abilities.speed) or 0 end
function getmagiclevel(cid) return tonumber(getItemInfo(item.itemid).abilities.magiclevelpoints) or 0 end
function getenergyprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentenergy ) or 0 end
function getearthprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentearth) or 0 end
function getfireprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentfire ) or 0 end
function getdeathprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentdeath) or 0 end
function geticeprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentice) or 0 end
function getholyprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentholy ) or 0 end
function getphysicalprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentphysical) or 0 end
function getlifedrainprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentlifedrain) or 0 end
function getmanadrainprotection(cid) return tonumber(getItemInfo(item.itemid).abilities.absorbpercentmanadrain) or 0 end
function getskillswords(cid) return tonumber(getItemInfo(item.itemid).abilities.skillsword) or 0 end
function getskillclubs(cid) return tonumber(getItemInfo(item.itemid).abilities.skillclub) or 0 end
function getskilldists(cid) return tonumber(getItemInfo(item.itemid).abilities.skilldist) or 0 end
function getskillshields(cid) return tonumber(getItemInfo(item.itemid).abilities.skillshield) or 0 end
function gethealthGain(cid) return tonumber(getItemInfo(item.itemid).abilities.healthGain) or 0 end
function gethealthTicks(cid) return tonumber(getItemInfo(item.itemid).abilities.healthTicks)/1000 or 0 end
function getmanaGain(cid) return tonumber(getItemInfo(item.itemid).abilities.manaGain) or 0 end
function getmanaTicks(cid) return tonumber(getItemInfo(item.itemid).abilities.manaTicks)/1000 or 0 end
function getmaxManaPoints(cid) return tonumber(getItemInfo(item.itemid).abilities.maxManaPoints) or 0 end
function getmaxHealthPoints(cid) return tonumber(getItemInfo(item.itemid).abilities.maxHealthPoints) or 0 end
function getmaxmanapercent(cid) local maxmana = 0 if tonumber(getItemInfo(item.itemid).abilities.maxmanapercent) > 100 then maxmana = tonumber(getItemInfo(item.itemid).abilities.maxmanapercent)-100 or 0 end  return maxmana end
function getmaxhealthpercent(cid) local maxhealth = 0 if tonumber(getItemInfo(item.itemid).abilities.maxhealthpercent) > 100 then maxhealth = tonumber(getItemInfo(item.itemid).abilities.maxhealthpercent)-100 or 0 end  return maxhealth end

local functions = {
    {"Arm:" , getarmor},
    {"Def:" , getdef},
    {"Atk:" , getattack},
    {"critical hit chance: +" , getcriticalhitchance,"%"},
    {"critical damage: +" , getcriticalhitdamage,"%"},
    {"attack speed: +"  , getattackspeed,"%"},
    {"damage reduction: +" , getdamagereduction,"%"},
    {"damage increase: +" , getdamageincrease,"%"},
    {"damage penetration: +" , getdamagepenetration,"%"},
    {"healing increase: +" , gethealingincrease,"%"},
    {"extra weapon attack: +" , getmoreweaponattack,"%"},
    {"dodge: +" , getdodge,"%"},
    {"life leech amount: +" , getlifeleech,"%"},
    {"mana leech amount: +" , getmanaleech,"%"},
    {"club fighting +" , getskillclubs},
    {"sword fighting +" , getskillswords},
    {"distance fighting +" , getskilldists},
    {"physical " , getphysicalprotection,"%"},
    {"energy " , getenergyprotection,"%"},
    {"ice " , geticeprotection,"%"},
    {"earth " , getearthprotection,"%"},
    {"fire " , getfireprotection,"%"},
    {"death " , getdeathprotection,"%"},
    {"holy " , getholyprotection,"%"},
    {"life drain " , getlifedrainprotection,"%"},
    {"mana drain " , getmanadrainprotection,"%"},
    {"health:" , gethealthGain},
    {"mana:" , getmanaGain},
    {"max mana +" , getmaxmanapercent,"%"},
    {"max health +" , getmaxhealthpercent,"%"}
}


local message = ""
for _, data in pairs(functions) do
    local slot = data[1]
    local func = data[2]
    local suffix = data[3]  or ''
    if func then
        local result = func(cid)
        if result > 0 or result < 0 then
            message = message .. "" .. slot .. "" .. result .. suffix  .. ", "
        end
    end
end
if string.len(message) > 0 then
    message = string.sub(message, 1, string.len(message)-2)
end

function getlvlandvocation(cid) 
    local lvlandvos = ""
if getItemInfo(item.itemid).minRequiredLevel > 0 then
lvlandvos = "\nIt can only be wielded properly by "..getItemInfo(item.itemid).vocationString.." of level "..getItemInfo(item.itemid).minRequiredLevel.." or higher."
  end
  if getItemInfo(item.itemid).minRequiredLevel == 0 then
lvlandvos = ""
  end
  return lvlandvos
end

function getitemdesc(cid) 
    local desc = ""
if getItemInfo(item.itemid).description == true then
desc = "\n"..getItemAttribute(item.uid, 'description').." or "..getItemInfo(item.itemid).description..""
  end
  if getItemInfo(item.itemid).description == false then
desc = ""
  end
  return desc
end

function getitemweigh(cid) 
    local weigh = ""
if getItemInfo(item.itemid).weight > 0 then
weigh = "\n It weighs "..getItemInfo(item.itemid).weight..".00 oz."
  end
  if getItemInfo(item.itemid).weight == 0 then
weigh = ""
  end
  return weigh
end

doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "" .. getItemArticleById(item.itemid) .. " "..getItemInfo(item.itemid).name.." (".. message..")."..getlvlandvocation(cid) .."".. getitemdesc(cid) ..""..getitemweigh(cid).."")
return true
end
GetitemInfoBySlot(cid, slot)
    return true
end