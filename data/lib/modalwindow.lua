places = {
        {placeName = '10 - Temple', placeStorage = 378627, placepos = {x = 1000, y = 1000, z = 7}},
        {placeName = '11 - Tasker', placeStorage = 378628, placepos = {x = 846, y = 971, z = 7}},
        {placeName = '12 - Quests Room', placeStorage = 378629, placepos = {x = 811, y = 798, z = 5}},
        {placeName = '13 - Infectanus Boss', placeStorage = 378630, placepos = {x = 1184, y = 957, z = 13}},
        {placeName = '14 - Ward Barbarian Boss', placeStorage = 378631, placepos = {x = 776, y = 271, z = 8}},
        {placeName = '15 - Ethershreck Boss', placeStorage = 378632, placepos = {x = 735, y = 554, z = 11}},
        {placeName = '16 - Dracola Boss', placeStorage = 378633, placepos = {x = 1062, y = 466, z = 7}},
        {placeName = '17 - Actors Power Boss', placeStorage = 378634, placepos = {x = 2329, y = 818, z = 7}},
        {placeName = '18 - Ancient Fungus Boss', placeStorage = 378635, placepos = {x = 1381, y = 776, z = 12}},
        {placeName = '19 - Rahemos Boss', placeStorage = 378636, placepos = {x = 2106, y = 441, z = 7}},
        {placeName = '20 - Azure Boss', placeStorage = 378637, placepos = {x = 2194, y = 563, z = 7}},
        {placeName = '21 - Dark Sorcerer Boss', placeStorage = 378638, placepos = {x = 2322, y = 281, z = 7}},
        {placeName = '22 - Glooth Bomb Boss', placeStorage = 378639, placepos = {x = 180, y = 515, z = 12}},
        {placeName = '23 - Mirage Key Island', placeStorage = 378640, placepos = {x = 2504, y = 1117, z = 5}},
        {placeName = '24 - Pirate Island', placeStorage = 378641, placepos = {x = 224, y = 1232, z = 7}},
        {placeName = '25 - Roshmuul Island', placeStorage = 378642, placepos = {x = 2445, y = 528, z = 6}},
        {placeName = '26 - Cerberus Boss', placeStorage = 378643, placepos = {x = 2650, y = 1115, z = 7}},
        {placeName = '27 - Shenlong Lord Boss', placeStorage = 378644, placepos = {x = 2493, y = 544, z = 15}},
        {placeName = '28 - Mutated Visco Boss', placeStorage = 378645, placepos = {x = 2453, y = 116, z = 7}},
        {placeName = '29 - Sorcelight Boss', placeStorage = 378646, placepos = {x = 2309, y = 1402, z = 15}},
        {placeName = '30 - Arcanum Boss', placeStorage = 378647, placepos = {x = 2202, y = 1172, z = 15}},
        {placeName = '31 - Gorillion Boss', placeStorage = 378648, placepos = {x = 2483, y = 1078, z = 15}},
        {placeName = '32 - Grimreaper Boss', placeStorage = 378649, placepos = {x = 2199, y = 1585, z = 15}},
        {placeName = '33 - Crystal Spider', placeStorage = 378650, placepos = {x = 1791, y = 3168, z = 6}},
        {placeName = '34 - Nyx Boss', placeStorage = 378651, placepos = {x = 5833, y = 3084, z = 8}},
        {placeName = '35 - Chillax Boss', placeStorage = 378652, placepos = {x = 1887, y = 3232, z = 6}},
        {placeName = '36 - Barbarian', placeStorage = 378653, placepos = {x = 1734, y = 3330, z = 3}},
        {placeName = '37 - Snowdrake Boss', placeStorage = 378654, placepos = {x = 2080, y = 3140, z = 7}}
        }

modalId = 1001
modalId2 = 1002
modalId3 = 1003
modalId4 = 1004
modalId5 = 1005
modalId6 = 1006

function sendCatacombWindow(cid)
modalWindowCreate(modalId, 'Waypoints', 'Choose your destination.')
modalWindowAddButton(modalId, 1, 'Close')
modalWindowAddButton(modalId, 2, 'Teleport')
setDefaultEnterButton(modalId, 2)
setDefaultEscapeButton(modalId, 1)

for i = 1, #places do
    if getCreatureStorage(cid, places[i].placeStorage) == 1 then
        addChoice(modalId, i, places[i].placeName)
    end
end  
sendToPlayer(cid, modalId)
return true
end


function sendCatacombWindowDaily(cid)
modalWindowCreate(modalId2, 'Question', 'Are you ready to commence the daily quest?')
modalWindowAddButton(modalId2, 1, 'No')
modalWindowAddButton(modalId2, 2, 'Yes')
setDefaultEnterButton(modalId2, 2)
setDefaultEscapeButton(modalId2, 1)
sendToPlayer(cid, modalId2)
return true
end



bosses = {
        {bossName = 'Demodras {Dragon}, 5 points.', bossNames = 'Demodras', bosspoints = 5, bossstorage = 350201},
        {bossName = 'The Old Widow {Wailing Widow}, 5 points.', bossNames = 'The Old Widow', bosspoints = 5, bossstorage = 350202},
        {bossName = 'Elite Akrabuut {Hero}, 5 points.', bossNames = 'Elite Akrabuut', bosspoints = 5, bossstorage = 350203},
        {bossName = 'The Many {Hydra}, 5 points.', bossNames = 'The Many', bosspoints = 5, bossstorage = 350204},
        {bossName = 'Elf Royal {Elves}, 5 points.', bossNames = 'Elf Royal', bosspoints = 5, bossstorage = 350212},
        {bossName = 'Furyosa {Fury}, 8 points.', bossNames = 'Furyosa', bosspoints = 8, bossstorage = 350205},
        {bossName = 'Plagirath {Elder Wyrm}, 8 points.', bossNames = 'Plagirath', bosspoints = 8, bossstorage = 350215},
        {bossName = 'paiz the pauperizer {Draken Elite}, 8 points.', bossNames = 'paiz the pauperizer', bosspoints = 8, bossstorage = 350206},
        {bossName = 'Stonecracker {Behemoth}, 10 points.', bossNames = 'Stonecracker', bosspoints = 10, bossstorage = 350207},
        {bossName = 'Heartless {Grim Reaper}, 10 points.', bossNames = 'Heartless', bosspoints = 10, bossstorage = 350208},
        {bossName = 'Inferno Blob {Hellfire Fighter}, 10 points.', bossNames = 'Inferno Blob', bosspoints = 10, bossstorage = 350214},
        {bossName = 'Arachnogar {Elite Spider}, 15 points.', bossNames = 'Arachnogar', bosspoints = 15, bossstorage = 350209},
        {bossName = 'Venomclaw the Tyrant {Vexclaw}, 15 points.', bossNames = 'Venomclaw the Tyrant', bosspoints = 15, bossstorage = 350210},
        {bossName = 'Dreadlord Azazel {Demon}, 20 points.', bossNames = 'Dreadlord Azazel', bosspoints = 20, bossstorage = 350211},
        {bossName = 'Devil Man {Little Devil}, 20 points.', bossNames = 'Devil Man', bosspoints = 20, bossstorage = 350213},
        {bossName = 'Meghanada {Ice Lich}, 30 points.', bossNames = 'Meghanada', bosspoints = 30, bossstorage = 350216},
        {bossName = 'Primeval Chieftain {Jungle Warrior}, 30 points.', bossNames = 'Primeval Chieftain', bosspoints = 30, bossstorage = 350217},
        {bossName = 'Alpha Ape {Cursed Ape}, 15 points.', bossNames = 'Alpha Ape', bosspoints = 15, bossstorage = 350218},
        {bossName = 'Mystiq {Spiky Carnivor}, 50 points.', bossNames = 'Mystiq', bosspoints = 50, bossstorage = 350219},
        {bossName = 'Blizzard {Barbarian}, 50 points.', bossNames = 'Blizzard', bosspoints = 50, bossstorage = 350220},
        {bossName = 'Kaltharion the Infinite {Twisted Shaper}, 30 points.', bossNames = 'Kaltharion the Infinite', bosspoints = 30, bossstorage = 350221},
        {bossName = 'Glaciel {silicron}, 50 points.', bossNames = 'Glaciel', bosspoints = 50, bossstorage = 350222},
        {bossName = 'Quara Pincher Scout {Quara}, 10 points.', bossNames = 'Quara Pincher Scout', bosspoints = 10, bossstorage = 350223},
        {bossName = 'The Evil Eye {Elder Bonelord}, 15 points.', bossNames = 'The Evil Eye', bosspoints = 15, bossstorage = 350224},
        {bossName = 'Bloodback {Alptramun}, 10 points.', bossNames = 'Bloodback', bosspoints = 10, bossstorage = 350225},
        {bossName = 'War Horse {Defiler}, 20 points.', bossNames = 'War Horse', bosspoints = 20, bossstorage = 350226},
        {bossName = 'Silver Dragon {Golden Dragon}, 50 points.', bossNames = 'Silver Dragon', bosspoints = 50, bossstorage = 350227}
        }

function sendCatacombWindowBoss(cid)
modalWindowCreate(modalId3, 'Task Bosses', "Select the boss you'd like to face.\nTask Points: "..getCreatureStorage(cid, POINTSSTORAGE)..".")
modalWindowAddButton(modalId3, 1, 'Close')
modalWindowAddButton(modalId3, 2, 'Choose')
setDefaultEnterButton(modalId3, 2)
setDefaultEscapeButton(modalId3, 1)
for i = 1, #bosses do
        addChoice(modalId3, i, bosses[i].bossName)
end 
sendToPlayer(cid, modalId3)
return true
end

function sendCatacombWindowBossDoll(cid)
modalWindowCreate(modalId6, 'Task Bosses', "Select the boss you'd like to face.\nTask Points: "..getCreatureStorage(cid, POINTSSTORAGE)..".")
modalWindowAddButton(modalId6, 1, 'Close')
modalWindowAddButton(modalId6, 2, 'Choose')
setDefaultEnterButton(modalId6, 2)
setDefaultEscapeButton(modalId6, 1)
for i = 1, #bosses do
        addChoice(modalId6, i, bosses[i].bossName)
end 
sendToPlayer(cid, modalId6)
return true
end

function sendCataWindowChangeSex(cid)
modalWindowCreate(modalId4, 'Question', 'Are you sure to change your sex for 2 premium days?')
modalWindowAddButton(modalId4, 1, 'No')
modalWindowAddButton(modalId4, 2, 'Yes')
setDefaultEnterButton(modalId4, 2)
setDefaultEscapeButton(modalId4, 1)
sendToPlayer(cid, modalId4)
return true
end

retro = {
        {outfitname = 'Retro Warrior',  outfitstorage = 19636},
        {outfitname = 'Retro Summoner', outfitstorage = 19635},
        {outfitname = 'Retro Noblewoman', outfitstorage = 19634},
        {outfitname = 'Retro Mage', outfitstorage = 19632},
        {outfitname = 'Retro Knight', outfitstorage = 19633},
        {outfitname = 'Retro Hunter', outfitstorage = 19631},
        {outfitname = 'Retro Citizen', outfitstorage = 19630}
        }

function sendRetroWindow(cid)
modalWindowCreate(modalId5, 'Waypoints', 'Choose your retro outfit.')
modalWindowAddButton(modalId5, 1, 'Close')
modalWindowAddButton(modalId5, 2, 'Get')
setDefaultEnterButton(modalId5, 2)
setDefaultEscapeButton(modalId5, 1)

for i = 1, #retro do
    if getCreatureStorage(cid, retro[i].outfitstorage) <= 0 then
        addChoice(modalId5, i, retro[i].outfitname)
    end
end  
sendToPlayer(cid, modalId5)
return true
end