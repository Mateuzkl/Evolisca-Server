function GetOutfitId(outfitName)
  local ret = 0
  local setname = outfitName
  if(setname == "Citizen") then ret = 1 elseif(setname == "Hunter") then ret = 2 elseif(setname == "Mage") then ret = 3 elseif(setname == "Knight") then ret = 4
  elseif(setname == "Noble") then ret = 5 elseif(setname == "Summoner") then ret = 6 elseif(setname == "Warrior") then ret = 7
  elseif(setname == "Barbarian") then ret = 8 elseif(setname == "Druid") then ret = 9 elseif(setname == "Wizard") then ret = 10 elseif(setname == "Oriental") then ret = 11
  elseif(setname == "Pirate") then ret = 12 elseif(setname == "Assassin") then ret = 13 elseif(setname == "Beggar") then ret = 14 elseif(setname == "Shaman") then ret = 15
  elseif(setname == "Norse") then ret = 16 elseif(setname == "Nightmare") then ret = 17 elseif(setname == "Jester") then ret = 18
  elseif(setname == "Brotherhood") then ret = 19 elseif(setname == "Demonhunter") then ret = 20 elseif(setname == "Yalaharian") then ret = 21 elseif(setname == "Warmaster") then ret = 22
  elseif(setname == "Wayfarer") then ret = 23 elseif(setname == "Soil Guardian") then ret = 24 elseif(setname == "Glooth Engineer") then ret = 25 elseif(setname == "Rascoohan") then ret = 26
  elseif(setname == "Golden") then ret = 27 elseif(setname == "Retro Warrior") then ret = 28 elseif(setname == "Retro Summoner") then ret = 29 elseif(setname == "Retro Noble") then ret = 30 elseif(setname == "Retro Mage") then ret = 31
  elseif(setname == "Retro Knight") then ret = 32 elseif(setname == "Retro Hunter") then ret = 33 elseif(setname == "Retro Citizen") then ret = 34 elseif(setname == "Poltergeist") then ret = 35 elseif(setname == "Revenant") then ret = 36
  elseif(setname == "Rune Master") then ret = 37 elseif(setname == "Merry Garb") then ret = 38 elseif(setname == "Dragon Slayer") then ret = 39 elseif(setname == "Conjurer") then ret = 40 elseif(setname == "Sea Dog") then ret = 41
  elseif(setname == "Pumpkin Mummy") then ret = 42 elseif(setname == "Winter Warden") then ret = 43 elseif(setname == "Pharaoh") then ret = 44 elseif(setname == "Entrepreneur") then ret = 45
  elseif(setname == "Deepling") then ret = 46 elseif(setname == "Demon") then ret = 47 elseif(setname == "Cave Explorer") then ret = 48 elseif(setname == "Dream Warden") then ret = 49
  elseif(setname == "Lupine Warden") then ret = 50 elseif(setname == "Chaos Acolyte") then ret = 51 elseif(setname == "Death Herald") then ret = 52 elseif(setname == "Ranger") then ret = 53
  elseif(setname == "Philosopher") then ret = 54 elseif(setname == "Evoker") then ret = 55 elseif(setname == "Hand of the Inquisition") then ret = 56 elseif(setname == "Siege Master") then ret = 57
  elseif(setname == "Void Master") then ret = 58  elseif(setname == "Arbalester") then ret = 59 elseif(setname == "Fencer") then ret = 60 elseif(setname == "Percht Raider") then ret = 61 elseif(setname == "Makeshift Warrior") then ret = 62 elseif(setname == "Formal Dress") then ret = 63
  elseif(setname == "Shadowlotus Disciple") then ret = 64 elseif(setname == "Ghost Blade") then ret = 65 elseif(setname == "Dragon Knight") then ret = 66 elseif(setname == "Legendary Warrior") then ret = 67
  elseif(setname == "Darklight Evoker") then ret = 68 elseif(setname == "Flamefury Mage") then ret = 69 elseif(setname == "Ancient Aucar") then ret = 70 elseif(setname == "Little Angel") then ret = 71
  elseif(setname == "Little Devil") then ret = 72 elseif(setname == "Armoured Archer") then ret = 73 elseif(setname == "Decaying Defender") then ret = 74 elseif(setname == "Nordic Chieftain") then ret = 75
  elseif(setname == "Fire-Fighter") then ret = 76 elseif(setname == "Demon Lord") then ret = 77 elseif(setname == "Dwarf") then ret = 78 elseif(setname == "Elfe") then ret = 79 elseif(setname == "Power Rangers") then ret = 80 elseif(setname == "Super Knight") then ret = 81 elseif(setname == "The Killer") then ret = 82
  elseif(setname == "Crown") then ret = 83 elseif(setname == "Saga") then ret = 84 elseif(setname == "Mythical Elf") then ret = 85 elseif(setname == "The King") then ret = 86
  elseif(setname == "The Demon") then ret = 87 elseif(setname == "Royal Man") then ret = 88 elseif(setname == "Battle Mage") then ret = 89 elseif(setname == "Draccoon Herald") then ret = 90
  elseif(setname == "Festive") then ret = 91 elseif(setname == "Frost Tracer") then ret = 92 elseif(setname == "Gorvash") then ret = 93
  elseif(setname == "Jouster") then ret = 94 elseif(setname == "Moth Cape") then ret = 95 elseif(setname == "Black Outfit") then ret = 96 elseif(setname == "Grove Keeper") then ret = 97
  elseif(setname == "Dream Warrior") then ret = 98 elseif(setname == "Sinister Archer") then ret = 99 elseif(setname == "Discoverer") then ret = 100 elseif(setname == "Mercenary") then ret = 101
  elseif(setname == "Sun Priest") then ret = 102 elseif(setname == "Herbalist") then ret = 103 elseif(setname == "Trophy Hunter") then ret = 104 elseif(setname == "Arena Champion") then ret = 105
  elseif(setname == "Puppeteer") then ret = 106 elseif(setname == "Ceremonial Garb") then ret = 107 elseif(setname == "Beastmaster") then ret = 108 elseif(setname == "Champion") then ret = 109
  elseif(setname == "Jersey") then ret = 110 elseif(setname == "Insectoid") then ret = 111 elseif(setname == "Rift Warrior") then ret = 112 elseif(setname == "Recruiter") then ret = 113
  elseif(setname == "Seaweaver") then ret = 114 elseif(setname == "Elementalist") then ret = 115 elseif(setname == "Afflicted") then ret = 116 elseif(setname == "Crystal Warlord") then ret = 117
  elseif(setname == "Trailblazer") then ret = 118 elseif(setname == "Orcsoberfest Garb") then ret = 119 elseif(setname == "Breezy Garb") then ret = 120 elseif(setname == "Lion of War") then ret = 121
  elseif(setname == "Owl Keeper") then ret = 122 elseif(setname == "Guidon Bearer") then ret = 123 elseif(setname == "Herder") then ret = 124
  elseif(setname == "Celestial Avenger") then ret = 125 elseif(setname == "Blade Dancer") then ret = 126 elseif(setname == "Beekeeper") then ret = 127
  elseif(setname == "Dwarf Geomancer") then ret = 128 elseif(setname == "Rootwalker") then ret = 129 elseif(setname == "Tormenter") then ret = 130
  end
  return ret
end




function GetMountId(mountName)
  local ret = 0
  if mountName == "Widow Queen" then
    ret = 1
  elseif mountName == "Racing Bird" then
    ret = 2
  elseif mountName == "War Bear" then
    ret = 3
  elseif mountName == "Black Sheep" then
    ret = 4
  elseif mountName == "Midnight Panther" then
    ret = 5
  elseif mountName == "Draptor" then
    ret = 6
  elseif mountName == "Titanica" then
    ret = 7
  elseif mountName == "Tin Lizzard" then
    ret = 8
  elseif mountName == "Blazebringer" then
    ret = 9
  elseif mountName == "Rapid Boar" then
    ret = 10
  elseif mountName == "Stampor" then
    ret = 11
  elseif mountName == "Undead Cavebear" then
    ret = 12
  elseif mountName == "Donkey" then
    ret = 13
  elseif mountName == "Tiger Slug" then
    ret = 14
  elseif mountName == "Uniwheel" then
    ret = 15
  elseif mountName == "Crystal Wolf" then
    ret = 16
  elseif mountName == "War Horse" then
    ret = 17
  elseif mountName == "Kingly Deer" then
    ret = 18
  elseif mountName == "Tamed Panda" then
    ret = 19
  elseif mountName == "Dromedary" then
    ret = 20
  elseif mountName == "Scorpion King" then
    ret = 21
  elseif mountName == "Rented Horse" then
    ret = 22
  elseif mountName == "Armoured War Horse" then
    ret = 23
  elseif mountName == "Shadow Draptor" then
    ret = 24
  elseif mountName == "Lady Bug" then
    ret = 27
  elseif mountName == "Manta Ray" then
    ret = 28
  elseif mountName == "Ironblight" then
    ret = 29
  elseif mountName == "Magma Crawler" then
    ret = 30
  elseif mountName == "Dragonling" then
    ret = 31
  elseif mountName == "Gnarlhound" then
    ret = 32
  elseif mountName == "Crimson Ray" then
    ret = 33
  elseif mountName == "Steelbeak" then
    ret = 34
  elseif mountName == "Water Buffalo" then
    ret = 35
  elseif mountName == "Tombstinger" then
    ret = 36
  elseif mountName == "Platesaurian" then
    ret = 37
  elseif mountName == "Ursagrodon" then
    ret = 38
  elseif mountName == "The Hellgrip" then
    ret = 39
  elseif mountName == "Noble Lion" then
    ret = 40
  elseif mountName == "Desert King" then
    ret = 41
  elseif mountName == "Shock Head" then
    ret = 42
  elseif mountName == "Walker" then
    ret = 43
  elseif mountName == "Azudocus" then
    ret = 44
  elseif mountName == "Carpacosaurus" then
    ret = 45
  elseif mountName == "Death Crawler" then
    ret = 46
  elseif mountName == "Flamesteed" then
    ret = 47
  elseif mountName == "Jade Lion" then
    ret = 48
  elseif mountName == "Jade Pincer" then
    ret = 49
  elseif mountName == "Nethersteed" then
    ret = 50
  elseif mountName == "Tempest" then
    ret = 51
  elseif mountName == "Winter King" then
    ret = 52
  elseif mountName == "Doombringer" then
    ret = 53
  elseif mountName == "Woodland Prince" then
    ret = 54
  elseif mountName == "Hailstorm Fury" then
    ret = 55
  elseif mountName == "Siegebreaker" then
    ret = 56
  elseif mountName == "Poisonbane" then
    ret = 57
  elseif mountName == "Blackpelt" then
    ret = 58
  elseif mountName == "Golden Dragonfly" then
    ret = 59
  elseif mountName == "Steel Bee" then
    ret = 60
  elseif mountName == "Copper Fly" then
    ret = 61
  elseif mountName == "Tundra Rambler" then
    ret = 62
  elseif mountName == "Highland Yak" then
    ret = 63
  elseif mountName == "Glacier Vagabond" then
    ret = 64
  elseif mountName == "Flying Divan" then
    ret = 65
  elseif mountName == "Magic Carpet" then
    ret = 66
  elseif mountName == "Floating Kashmir" then
    ret = 67
  elseif mountName == "Ringtail Waccoon" then
    ret = 68
  elseif mountName == "Night Waccoon" then
    ret = 69
  elseif mountName == "Emerald Waccoon" then
    ret = 70
  elseif mountName == "Glooth Glider" then
    ret = 71
  elseif mountName == "Shadow Hart" then
    ret = 72
  elseif mountName == "Black Stag" then
    ret = 73
  elseif mountName == "Emperor Deer" then
    ret = 74
  elseif mountName == "Flitterkatzen" then
    ret = 75
  elseif mountName == "Venompaw" then
    ret = 76
  elseif mountName == "Batcat" then
    ret = 77
  elseif mountName == "Sea Devil" then
    ret = 78
  elseif mountName == "Coralripper" then
    ret = 79
  elseif mountName == "Plumfish" then
    ret = 80
  elseif mountName == "Gorongra" then
    ret = 81
  elseif mountName == "Noctungra" then
    ret = 82
  elseif mountName == "Silverneck" then
    ret = 83
  elseif mountName == "Slagsnare" then
    ret = 84
  elseif mountName == "Nightstinger" then
    ret = 85
  elseif mountName == "Razorcreep" then
    ret = 86
  elseif mountName == "Rift Runner" then
    ret = 87
  elseif mountName == "Nightdweller" then
    ret = 88
  elseif mountName == "Frostflare" then
    ret = 89
  elseif mountName == "Cinderhoof" then
    ret = 90
  elseif mountName == "Mouldpincer" then
    ret = 91
  elseif mountName == "Bloodcurl" then
    ret = 92
  elseif mountName == "Leafscuttler" then
    ret = 93
  elseif mountName == "Sparkion" then
    ret = 94
  elseif mountName == "Swamp Snapper" then
    ret = 95
  elseif mountName == "Mould Shell" then
    ret = 96
  elseif mountName == "Reed Lurker" then
    ret = 97
  elseif mountName == "Neon Sparkid" then
    ret = 98
  elseif mountName == "Vortexion" then
    ret = 99
  elseif mountName == "Ivory Fang" then
    ret = 100
  elseif mountName == "Shadow Claw" then
    ret = 101
  elseif mountName == "Snow Pelt" then
    ret = 102
  elseif mountName == "Jackalope" then
    ret = 103
  elseif mountName == "Dreadhare" then
    ret = 104
  elseif mountName == "Wolpertinger" then
    ret = 105
  elseif mountName == "Stone Rhino" then
    ret = 106
  elseif mountName == "Gold Sphinx" then
    ret = 107
  elseif mountName == "Emerald Sphinx" then
    ret = 108
  elseif mountName == "Shadow Sphinx" then
    ret = 109
  elseif mountName == "Jungle Saurian" then
    ret = 110
  elseif mountName == "Ember Saurian" then
    ret = 111
  elseif mountName == "Lagoon Saurian" then
    ret = 112
  elseif mountName == "Blazing Unicorn" then
    ret = 113
  elseif mountName == "Arctic Unicorn" then
    ret = 114
  elseif mountName == "Prismatic unicorn" then
    ret = 115
  elseif mountName == "Cranium Spider" then
    ret = 116
  elseif mountName == "Cave Tarantula" then
    ret = 117
  elseif mountName == "Gloom Widow" then
    ret = 118
  elseif mountName == "Mole" then
    ret = 119
  elseif mountName == "Marsh Toad" then
    ret = 120
  elseif mountName == "Sanguine Frog" then
    ret = 121
  elseif mountName == "Toxic Toad" then
    ret = 122
  elseif mountName == "Ebony Tiger" then
    ret = 123
  elseif mountName == "Feral Tiger" then
    ret = 124
  elseif mountName == "Jungle Tiger" then
    ret = 125
  elseif mountName == "Fleeting Knowledge" then
    ret = 126
  elseif mountName == "Tawny Owl" then
    ret = 127
  elseif mountName == "Snowy Owl" then
    ret = 128
  elseif mountName == "Boreal Owl" then
    ret = 129
  elseif mountName == "Lacewing Moth" then
    ret = 130
  elseif mountName == "Hibernal Moth" then
    ret = 131
  elseif mountName == "Cold Percht Sleigh" then
    ret = 132
  elseif mountName == "Bright Percht Sleigh" then
    ret = 133
  elseif mountName == "Dark Percht Sleigh" then
    ret = 134
  elseif mountName == "Festive Snowman" then
    ret = 135
  elseif mountName == "Muffled Snowman" then
    ret = 136
  elseif mountName == "Caped Snowman" then
    ret = 137
  elseif mountName == "Rabbit Rickshaw" then
    ret = 138
  elseif mountName == "Bunny Dray" then
    ret = 139
  elseif mountName == "Cony Cart" then
    ret = 140
  elseif mountName == "River Crocovile" then
    ret = 141
  elseif mountName == "Swamp Crocovile" then
    ret = 142
  elseif mountName == "Nightmarish Crocovile" then
    ret = 143
  elseif mountName == "Gryphon" then
    ret = 144
  elseif mountName == "Jousting Eagle" then
    ret = 145
  elseif mountName == "Cerberus Champion" then
    ret = 146
  elseif mountName == "Cold Percht Sleigh Variant" then
    ret = 147
  elseif mountName == "Bright Percht Sleigh Variant" then
    ret = 148
  elseif mountName == "Dark Percht Sleigh Variant" then
    ret = 149
  elseif mountName == "Cold Percht Sleigh Final" then
    ret = 150
  elseif mountName == "Bright Percht Sleigh Final" then
    ret = 151
  elseif mountName == "Dark Percht Sleigh Final" then
    ret = 152
  elseif mountName == "Battle Badger" then
    ret = 153
  elseif mountName == "Ether Badger" then
    ret = 154
  elseif mountName == "Zaoan Badger" then
    ret = 155
  elseif mountName == "Blue Rolling Barrel" then
    ret = 156
  elseif mountName == "Red Rolling Barrel" then
    ret = 157
  elseif mountName == "Green Rolling Barrel" then
    ret = 158
  elseif mountName == "Floating Sage" then
    ret = 159
  elseif mountName == "Floating Scholar" then
    ret = 160
  elseif mountName == "Floating Augur" then
    ret = 161
  elseif mountName == "Haze" then
    ret = 162
  elseif mountName == "Antelope" then
    ret = 163
  elseif mountName == "Snow Strider" then
    ret = 164
  elseif mountName == "Dusk Pryer" then
    ret = 165
  elseif mountName == "Dawn Strayer" then
    ret = 166
  elseif mountName == "Spectral Horse" then
    ret = 167
  elseif mountName == "Savanna Ostrich" then
    ret = 168
  elseif mountName == "Coral Rhea" then
    ret = 169
  elseif mountName == "Eventide Nandu" then
    ret = 170
  elseif mountName == "Voracious Hyaena" then
    ret = 171
  elseif mountName == "Cunning Hyaena" then
    ret = 172
  elseif mountName == "Scruffy Hyaena" then
    ret = 173
  elseif mountName == "White Lion" then
    ret = 174
  elseif mountName == "Krakoloss" then
    ret = 175
  elseif mountName == "Merry Mammoth" then
    ret = 176
  elseif mountName == "Holiday Mammoth" then
    ret = 177
  elseif mountName == "Festive Mammoth" then
    ret = 178
  elseif mountName == "Void Watcher" then
    ret = 179
  elseif mountName == "Rune Watcher" then
    ret = 180
  elseif mountName == "Rift Watcher" then
    ret = 181
  elseif mountName == "Emerald Raven" then
    ret = 182
  elseif mountName == "Radiant Raven" then
    ret = 183
  elseif mountName == "Mystic Raven" then
    ret = 184
  elseif mountName == "Jousting Horse" then
    ret = 185
  elseif mountName == "Mutated Abomination" then
    ret = 186
  elseif mountName == "Winterstride" then
    ret = 187
  elseif mountName == "Spectral Gray Horse" then
    ret = 188
  elseif mountName == "Spirit of Purity" then
    ret = 189
  elseif mountName == "Singeing Steed" then
    ret = 190
  elseif mountName == "Foxmouse" then
    ret = 191
  elseif mountName == "Darkfire Devourer" then
    ret = 192
  elseif mountName == "Boisterous Bull" then
    ret = 193
  elseif mountName == "Surly Steer" then
    ret = 194
  elseif mountName == "Ink Spotted Koi" then
    ret = 195
  elseif mountName == "Tangerine Flecked Koi" then
    ret = 196
  elseif mountName == "Brass Speckled Koi" then
    ret = 197
  elseif mountName == "Bogwurm" then
    ret = 198
  elseif mountName == "Cinnamon Ibex" then
    ret = 199
  elseif mountName == "Mint Ibex" then
    ret = 200
  elseif mountName == "Obsidian Shrine" then
    ret = 201
  elseif mountName == "Jade Shrine" then
    ret = 202
  elseif mountName == "Poppy Ibex" then
    ret = 203
  elseif mountName == "Topaz Shrine" then
    ret = 204
  elseif mountName == "Doom Skull" then
    ret = 205
  elseif mountName == "Magma Skull" then
    ret = 206
  elseif mountName == "Corpsefire Skull" then
    ret = 207
  elseif mountName == "Dawnbringer Pegasus" then
    ret = 208
  elseif mountName == "Wrathfire Pegasus" then
    ret = 209
  elseif mountName == "Skybreaker Pegasus" then
    ret = 210
  elseif mountName == "Bumblebee" then
    ret = 211
  elseif mountName == "Glacier Wyrm" then
    ret = 212
  elseif mountName == "Bog Tyrant" then
    ret = 213
  elseif mountName == "Crimson Fang" then
    ret = 214
  elseif mountName == "Ripptor" then
    ret = 215
  elseif mountName == "Mystic Jaguar" then
    ret = 216
  end
  return ret
end


function GetWingsId(wingName)
  local ret = 0
  if wingName == "Ember Wings" then
    ret = 1
  elseif wingName == "Space Wings" then
    ret = 2
  elseif wingName == "Demonic Skull Wings" then
    ret = 3
  elseif wingName == "Spotted Wings" then
    ret = 4
  elseif wingName == "Fires Embrace Wings" then
    ret = 5
  elseif wingName == "Smokey Clouds Wings" then
    ret = 6
  elseif wingName == "Skeletal Wings" then
    ret = 7
  elseif wingName == "Archangel Wings" then
    ret = 8
  elseif wingName == "Shadow Hands Wings" then
    ret = 9
  elseif wingName == "Boned Dragon Wings" then
    ret = 10
  elseif wingName == "Feathered Wings" then
    ret = 11
  elseif wingName == "Charged Wings" then
    ret = 12
  elseif wingName == "Feather Tipped Fairy Wings" then
    ret = 13
  elseif wingName == "Blood Horns Wings" then
    ret = 14
  elseif wingName == "Enchanted Twig Wings" then
    ret = 15
  elseif wingName == "Hellcore Wings" then
    ret = 16
  elseif wingName == "Ancient Wings" then
    ret = 17
  elseif wingName == "Magma Wings" then
    ret = 18
  elseif wingName == "Butterfly Wings" then
    ret = 19
  elseif wingName == "Angel Wings" then
    ret = 20
  elseif wingName == "Parrot Wings" then
    ret = 21
  elseif wingName == "Red Diamond Wings" then
    ret = 22
  elseif wingName == "Energy Wings" then
    ret = 23
  elseif wingName == "Bora Wings" then
    ret = 24
  elseif wingName == "Green Crystal Wings" then
    ret = 25
  elseif wingName == "Golden Wings" then
    ret = 26
  elseif wingName == "Menelaus blue Wings" then
    ret = 27
  elseif wingName == "Chocolate Wings" then
    ret = 28
  elseif wingName == "Rainbow Wings" then
    ret = 29
  elseif wingName == "Electromagnetic Wings" then
    ret = 30
  elseif wingName == "Electric Wings" then
    ret = 31
  elseif wingName == "Steel Wings" then
    ret = 32
  end
  return ret
end


function GetAurasId(auraName)
  local ret = 0
  if auraName == "Blood Circle" then
    ret = 1
  elseif auraName == "Shadow Minions" then
    ret = 2
  elseif auraName == "Rising Blood Skulls" then
    ret = 3
  elseif auraName == "Blood Pool" then
    ret = 4
  elseif auraName == "Fierce Aura" then
    ret = 5
  elseif auraName == "Water Droplets" then
    ret = 6
  elseif auraName == "Death Ring" then
    ret = 7
  elseif auraName == "Energy Aura" then
    ret = 8
  elseif auraName == "Evil Aura" then
    ret = 9
  elseif auraName == "Angel's Crown Aura" then
    ret = 10
  elseif auraName == "Fierce Stars Aura" then
    ret = 11
  elseif auraName == "Fire Circle" then
    ret = 12
  elseif auraName == "Orbs Circle" then
    ret = 13
  elseif auraName == "Spiritual Energy" then
    ret = 14
  elseif auraName == "Blue Aurora" then
    ret = 15
  elseif auraName == "Blue Orbs" then
    ret = 16
  elseif auraName == "Obliterating Aura" then
    ret = 17
  elseif auraName == "Fire Bender" then
    ret = 18
  elseif auraName == "Sacred Aura" then
    ret = 19
  elseif auraName == "Soulfire Aura" then
    ret = 20
  elseif auraName == "Courage Aura" then
    ret = 21
  elseif auraName == "White Flash" then
    ret = 22
  elseif auraName == "Hydrogen" then
    ret = 23
  elseif auraName == "Shine Effect" then
    ret = 24
  elseif auraName == "Pollution Aura" then
    ret = 25
  elseif auraName == "Electric Aura" then
    ret = 26
  elseif auraName == "Green Crystal Aura" then
    ret = 27
  elseif auraName == "Red Diamond Aura" then
    ret = 28
  elseif auraName == "Bora Aura" then
    ret = 29
  elseif auraName == "Orbs Aura" then
    ret = 30
  elseif auraName == "Amaterasu Aura" then
    ret = 31
  elseif auraName == "Electromagnetic Aura" then
    ret = 32
  elseif auraName == "Floating Aura" then
    ret = 33
  elseif auraName == "Energy Balls Aura" then
    ret = 34
  elseif auraName == "Heavenly Aura" then
    ret = 35
  elseif auraName == "Red Radiant Aura" then
    ret = 36
  end
  return ret
end


function GetShaderId(shaderName)
    local shaderMap = {
        ["White Rage"] = 1,
        ["Green Rage"] = 2,
        ["Red Rage"] = 3,
        ["Black Rage"] = 4,
        ["sun"] = 5,
        ["cosmos"] = 6,
        ["blood"] = 7,
        ["Night"] = 8,
        ["Blue Galaxy"] = 9,
        ["Retro"] = 10,
        ["Galaxy Colors"] = 11,
        ["Shimmering"] = 12,
        ["Drunk"] = 13,
        ["stars"] = 14,
        ["gold"] = 15,
        ["rainbow"] = 16,
        ["static"] = 17,
        ["purplesky"] = 18,
        ["camouflage"] = 19,
        ["ice"] = 20,
        ["purpleneon"] = 21,
        ["glitch"] = 22,
        ["Galaxy"] = 23,
        ["Circle Shine"] = 24,
        ["Flaming"] = 25,
        ["Charged Venom"] = 26,
        ["Dark Energy"] = 27,
        ["Vampiric Energy"] = 28,
        ["Electric Phantom"] = 29,
        ["Vampiric"] = 30,
        ["Enterprise"] = 31,
        ["Cinetic"] = 32,
        ["Grape Ozeus"] = 33,
        ["Confused"] = 34,
        ["Energizer"] = 35,
        ["Dortmond"] = 36,
        ["Bloohs"] = 37
    }

    return shaderMap[shaderName] or 0
end


function GetbirdsId(birdsName)
    local birdsMap = {
        ["Spectre"] = 1,
        ["Esabon"] = 2,
        ["Green Bat"] = 3,
        ["Ynremr"] = 4,
        ["Bast"] = 5,
        ["Lorenna"] = 6,
        ["Iatosr"] = 7,
        ["Flamebringer"] = 8,
        ["Magmortar"] = 9
    }

    return birdsMap[birdsName] or 0
end

function GetOutfitstorage(retroName)
  local ret = 0
  local setname = retroName
  if(setname == "Retro Mage") then ret = 19632 elseif(setname == "Retro Summoner") then ret = 19635 
  elseif(setname == "Retro Warrior") then ret = 19636 elseif(setname == "Retro Knight") then ret = 19633 
  elseif(setname == "Retro Hunter") then ret = 19631 elseif(setname == "Retro Citizen") then ret = 19630 
  elseif(setname == "Retro Noble") then ret = 19634
  end
  return ret
end



outfitsTable = {
  ["Knight"] = {requiredItems = {{2157,15},{40407,10},{22396,2},{5892,2}}}, -- 15 gn + 10 star coin + 2 cluster of solaces + [2 huge chunk of crude irons ~~ loot from bosses} dracola +ethershreck + ward barbarian + infectanus.
  ["Noble"] = {requiredItems = {{2157,30}}}, -- 30 gn
  ["Warrior"] = {requiredItems = {{2157,200},{40407,100},{22396,6},{10020,1}}}, -- 200 gn + 100 star coin + 6 cluster of solaces + [dragon claw ~~ loot from demodras boss].
  ["Barbarian"] = {requiredItems = {{2157,200},{40407,100},{22396,6},{6553,1}}}, -- 200 gn + 100 star coin + 6 cluster of solaces + [ruthless axe ~~ loot from the old widow boss].
  ["Druid"] = {requiredItems = {{2157,40},{40407,30},{22396,3},{2129,1}}}, -- 40 gn + 30 star coin + 3 cluster of solaces + [wolf tooth chain ~~ loot from desert dungeon boss]
  ["Wizard"] = {requiredItems = {{2157,70},{40407,50},{22396,3},{5922,50}}}, -- 70 gn + 50 star coin + 3 cluster of solaces + [50 holy orchid ~~ loot from Elf Royal]
  ["Oriental"] = {requiredItems = {{2157,150},{40407,80},{22396,5},{11423,1}}}, -- 150 gn + 80 star coin + 5 cluster of solaces + [coral comb ~~ loot from Furyosa]
  ["Pirate"] = {requiredItems = {{2157,100},{40407,60},{22396,3},{2385,1}}}, -- 100 gn + 60 star coin + 3 cluster of solaces + [sabre ~~ loot from Stonecracker]
  ["Assassin"] = {requiredItems = {{2157,200},{40407,100},{22396,5},{5895,400}}}, -- 200 gn + 100 star coin + 3 cluster of solaces + [400 fish fish ~~ loot from Quara monster]
  ["Beggar"] = {requiredItems = {{2157,35},{40407,20},{22396,2},{5883,20}}}, -- 35 gn + 20 star coin + 2 cluster of solaces + [20 ape fur loot from ape dung monster]
  ["Shaman"] = {requiredItems = {{2157,100},{40407,50},{22396,4},{5015,1}}}, -- 100 gn + 50 star coin + 4 cluster of solaces + [mandrakes loot from Paiz The Pauperizer].
  ["Norse"] = {requiredItems = {{2157,80},{40407,40},{22396,3},{7290,200}}}, -- 80 gn + 40 star coin + 3 cluster of solaces + [200 shards ~~ loot from frost dragon}
  ["Nightmare"] = {requiredItems = {{2157,200},{40407,100},{22396,6},{6500,500}}}, -- 200 gn + 100 star coin + 6 cluster of solaces + [500 demonic essences ~~ loot from Alptramun and grim]
  ["Jester"] = {requiredItems = {{2157,50},{40407,30},{22396,3},{9693,1}}}, -- 50 gn + 30 star coin + 3 cluster of solaces +[ 1 jester doll ~~~ loot from Infernalist but very rare]
  ["Brotherhood"] = {requiredItems = {{2157,350},{40407,100},{22396,10},{26168,5}}}, -- 350 gn + 100 star coin + 10 cluster of solaces + [5 spying eye ~~~ loot in Braindeath and Elder Bonelord]
  ["Demonhunter"] = {requiredItems = {{2157,350},{40407,100},{22396,10},{5905,200}}}, -- 350 gn + 100 star coin + 10 cluster of solaces + [200 vampire dust ~~~ loot skining from Alptramun corpse]
  ["Yalaharian"] = {requiredItems = {{2157,200},{40407,100},{22396,6},{41120,1}}}, -- 200 gn + 100 star coin + 6 cluster of solaces +[ 1 wand of Yalaharian ~~~ loot from survivor dung boss very rare]
  ["Warmaster"] = {requiredItems = {{2157,200},{40407,100},{22396,6},{10127,1}}}, -- 200 gn + 100 star coin + 6 cluster of solaces +[ 1 golden warrior trophy ~~~ loot events]
  ["Wayfarer"] = {requiredItems = {{2157,200},{40407,100},{22396,8},{10554,10}}}, -- 200 gn + 100 star coin + 8 cluster of solaces + [10 hellhound slobber ~~~ loot from bosses 800+]
  --STORE OUTFIT
  ["Soil Guardian"] = {requiredItems = {{2157,250},{40407,300},{22396,6}}}, -- 250 gn + 300 star coin + 6 cluster of solaces
  ["Glooth Engineer"] = {requiredItems = {{2157,250},{40407,300},{22396,6}}}, -- 250 gn + 300 star coin + 6 cluster of solaces
  --["Pumpkin Mummy"] = {requiredItems = {{2157,300},{40407,300},{22396,7}}}, -- 300 gn + 100 star coin + 7 cluster of solaces
  ["Rune Master"] = {requiredItems = {{2157,1000},{40407,300},{22396,12}}}, -- 1000 gn + 300 star coin + 12 cluster of solaces
  ["Conjurer"] = {requiredItems = {{2157,800}, {40407,200}, {22396,13}}}, -- 800 gn + 200 star coin + 13 cluster of solaces
  ["Rascoohan"] = {requiredItems = {{2157,300},{40407,100},{22396,7}}}, -- 300 gn + 100 star coin + 7 cluster of solaces
  ["Merry Garb"] = {requiredItems = {{2157,300},{40407,100},{22396,7}}}, -- 300 gn + 100 star coin + 7 cluster of solaces
  ["Ranger"] = {requiredItems = {{2157,800},{40407,150},{22396,11}}}, -- 800 gn + 150 star coin + 11 cluster of solaces
  ["Death Herald"] = {requiredItems = {{2157,600},{40407,130},{22396,6}}}, -- 600 gn + 130 star coin + 6 cluster of solaces
  ["Dream Warden"] = {requiredItems = {{2157,800},{40407,200},{22396,10}}}, -- 800 gn + 200 star coin + 10 cluster of solaces
  ["Dragon Slayer"] = {requiredItems = {{2157,800},{40407,200},{22396,10}}}, -- 800 gn + 200 star coin + 10 cluster of solaces
  ["Lupine Warden"] = {requiredItems = {{2157,600},{40407,110},{22396,6}}}, -- 600 gn + 110 star coin + 6 cluster of solaces
  ["Entrepreneur"] = {requiredItems = {{2157,800},{40407,200},{22396,12}}}, -- 800 gn + 200 star coin + 12 cluster of solaces
  ["Demon"] = {requiredItems = {{2157,800},{40407,200},{22396,9}}}, -- 800 gn + 200 star coin + 9 cluster of solaces
  ["Void Master"] = {requiredItems = {{2157,900},{40407,250},{22396,13}}}, -- 900 gn + 250 star coin + 13 cluster of solaces
  ["Siege Master"] = {requiredItems = {{2157,750},{40407,150},{22396,10}}}, -- 750 gn + 150 star coin + 10 cluster of solaces
  ["Philosopher"] = {requiredItems = {{2157,600},{40407,120},{22396,8}}}, -- 600 gn + 120 star coin + 8 cluster of solaces
  ["Chaos Acolyte"] = {requiredItems = {{2157,600},{40407,100},{22396,6}}}, -- 600 gn + 100 star coin + 6 cluster of solaces
  ["Arbalester"] = {requiredItems = {{2157,850},{40407,180},{22396,10}}}, -- 850 gn + 180 star coin + 10 cluster of solaces
  ["Deepling"] = {requiredItems = {{2157,800},{40407,200},{22396,9}}}, -- 800 gn + 200 star coin + 9 cluster of solaces
  ["Fencer"] = {requiredItems = {{2157,850},{40407,180},{22396,10}}}, -- 850 gn + 180 star coin + 10 cluster of solaces
  ["Percht Raider"] = {requiredItems = {{2157,850},{40407,180},{22396,10}}}, -- 850 gn + 180 star coin + 10 cluster of solaces
  ["Makeshift Warrior"] = {requiredItems = {{2157,720},{40407,150},{22396,10}}}, -- 720 gn + 150 star coin + 10 cluster of solaces
  ["Formal Dress"] = {requiredItems = {{2157,600},{40407,100},{22396,7}}}, -- 600 gn + 100 star coin + 7 cluster of solaces
  ["Dragon Knight"] = {requiredItems = {{2157,1000},{40407,300},{22396,15}}}, -- 1000 gn + 300 star coin + 15 cluster of solaces
  ["Ancient Aucar"] = {requiredItems = {{2157,1000},{40407,250},{22396,13}}}, -- 1000 gn + 250 star coin + 13 cluster of solaces
  ["Trophy Hunter"] = {requiredItems = {{2157,800},{40407,200},{22396,8}}}, -- 800 gn + 200 star coin + 8 cluster of solaces
  ["Ceremonial Garb"] = {requiredItems = {{2157,1000},{40407,200},{22396,15}}}, -- 1000 gn + 200 star coin + 15 cluster of solaces
  ["Arena Champion"] = {requiredItems = {{2157,1000},{40407,280},{22396,12}}}, -- 1000 gn + 280 star coin + 12 cluster of solaces
  ["Insectoid"] = {requiredItems = {{2157,1000},{40407,280},{22396,12}}}, -- 1000 gn + 280 star coin + 12 cluster of solaces
  ["Rift Warrior"] = {requiredItems = {{2157,1000},{40407,300},{22396,15}}}, -- 1000 gn + 300 star coin + 15 cluster of solaces
  ["Seaweaver"] = {requiredItems = {{2157,750},{40407,160},{22396,9}}}, -- 750 gn + 160 star coin + 9 cluster of solaces
  ["Elementalist"] = {requiredItems = {{2157,800},{40407,150},{22396,14}}}, -- 800 gn + 150 star coin + 14 cluster of solaces
  ["Afflicted"] = {requiredItems = {{2157,1000},{40407,280},{22396,12}}}, -- 1000 gn + 280 star coin + 12 cluster of solaces
  ["Crystal Warlord"] = {requiredItems = {{2157,1000},{40407,350},{22396,15}}}, -- 1000 gn + 350 star coin + 15 cluster of solaces
  ["Trailblazer"] = {requiredItems = {{2157,820},{40407,175},{22396,11}}}, -- 820 gn + 175 star coin + 11 cluster of solaces
  ["Fire-Fighter"] = {requiredItems = {{2157,1000},{40407,250},{22396,15}}}, -- 1000 gn + 250 star coin + 15 cluster of solaces
  --END OF STORE
  --RETRO OUTFITS
  ["Retro Citizen"] = {requiredItems = {{2157,2500},{40407,2000},{22396,25}}}, -- 2500 gn + 2000 star coin + 25 cluster of solaces
  ["Retro Hunter"] = {requiredItems = {{2157,2500},{40407,2000},{22396,25}}}, -- 2500 gn + 2000 star coin + 25 cluster of solaces
  ["Retro Mage"] = {requiredItems = {{2157,2500},{40407,2000},{22396,25}}}, -- 2500 gn + 2000 star coin + 25 cluster of solaces
  ["Retro Knight"] = {requiredItems = {{2157,2500},{40407,2000},{22396,25}}}, -- 2500 gn + 2000 star coin + 25 cluster of solaces
  ["Retro Noble"] = {requiredItems = {{2157,2500},{40407,2000},{22396,25}}}, -- 2500 gn + 2000 star coin + 25 cluster of solaces
  ["Retro Summoner"] = {requiredItems = {{2157,2500},{40407,2000},{22396,25}}}, -- 2500 gn + 2000 star coin + 25 cluster of solaces
  ["Retro Warrior"] = {requiredItems = {{2157,2500},{40407,2000},{22396,25}}}, -- 2500 gn + 2000 star coin + 25 cluster of solaces
  --END OF RETRO OUTFITS
  ["Herder"] = {requiredItems = {{2157,1000},{40407,500},{22396,13},{27630,5}}}, -- 1000 gold nuggets + 500 star coin + 13 cluster of solaces + [ 5x prismatic quartzs loot from Fangmire (artifact system)]
  ["Evoker"] = {requiredItems = {{2157,700},{40407,500},{22396,11},{5881,300}}}, -- 700 gold nuggets + 500 star coin + 11 cluster of solaces + [ 300 lizard scales loot and skining from lizard]
  ["Jouster"] = {requiredItems = {{2157,1000},{40407,800},{22396,11},{35233,2}}}, -- 1000 gold nuggets + 800 star coin + 11 cluster of solaces + [2 cobra sword loot from Vexclaw task boss]
  ["Dream Warrior"] = {requiredItems = {{2157,800},{40407,650},{22396,9},{34068,1}}}, -- 800 gold nuggets + 650 star coin + 9 cluster of solaces + [1 ectoplasmic shield ~~~ loot from Captain Jones] boss have 25% chance spawn 3 time per day
  ["Sinister Archer"] = {requiredItems = {{2157,1000},{40407,800},{22396,14},{36416,1}}}, -- 1000 gold nuggets + 800 star coin + 14 cluster of solaces + [1 bow of cataclysm loot from Zarabustor] boss have 25% chance spawn 2 time per day
  ["Discoverer"] = {requiredItems = {{2157,1500},{40407,850},{22396,15},{9967,500}}}, -- 1500 gold nuggets + 850 star coin + 15 cluster of solaces + [500 glob of acid slime loot from Defiler]
  ["Herbalist"] = {requiredItems = {{2157,820},{40407,500},{22396,11},{36280,1}}}, -- 820 gold nuggets + 500 star coin + 11 cluster of solaces +[1 small tortoise loot from demon task boss]
  ["Puppeteer"] = {requiredItems = {{2157,1000},{40407,700},{22396,13},{36205,10}}}, -- 1000 gold nuggets + 700 star coin + 13 cluster of solaces +[10 silver mask loot from War Golem]
  ["Guidon Bearer"] = {requiredItems = {{2157,1500},{40407,700},{22396,10},{33986,4}}}, -- 1500 gold nuggets + 700 star coin + 10 cluster of solaces +[4x poison gland loot from Shadowfang Alpha (artifact system)]
  ["Beastmaster"] = {requiredItems = {{2157,1000},{40407,500},{22396,13},{46144,1}}}, -- 1000 gold nuggets + 500 star coin + 13 cluster of solaces + [sun stone reward from daily reward]
  ["Orcsoberfest Garb"] = {requiredItems = {{2157,1500},{40407,700},{22396,15},{46152,1}}}, -- 1500 gold nuggets + 700 star coin + 15 cluster of solaces + [1 inactive sun stone loot from  roulette_system]
  ["Breezy Garb"] = {requiredItems = {{2157,820},{40407,650},{22396,11},{36458,300}}}, -- 820 gold nuggets + 650 star coin + 11 cluster of solaces + [300 Urmahlullu's Manes loot from Deepling Warrior]
  ["Owl Keeper"] = {requiredItems = {{2157,1200},{40407,700},{22396,13},{36457,500}}}, -- 1200 gold nuggets + 700 star coin + 13 cluster of solaces + [500 Urmahlullu's Tails loot from Destroyer]
}

mountsTable = {
["War Bear"] = {requiredItems = {{2157,30},{22397,3},{40407,30},{5907,1}}},-- 30x gold nuggets + 30x star coin + 3x dream matters + [1x slingshot loot from Tortoise]
["Black Sheep"] = {requiredItems = {{2157,30},{22397,3},{40407,30},{13295,1}}}, -- 30x gold nuggets + 30x star coin + 3x dream matters + [1x reins loot from Demon Skeleton]
["Titanica"] = {requiredItems = {{2157,80},{22397,5},{40407,50},{13305,1}}}, -- 80x gold nuggets + 50x star coin + 5x dream matters + [1x giant shrimp loot from Titanica]
["Tin Lizzard"] = {requiredItems = {{2157,80},{22397,10},{40407,10},{13292,1}}}, -- 80x gold nuggets + 50x star coin + 5x dream matters + [1x tin key get when done servants task and use noperative tin lizzard.]
["Blazebringer"] = {requiredItems = {{2157,200},{22397,4},{40407,100},{18425,100}}}, -- 200x gold nuggets + 100x star coin + 4x dream matters + [100x blazing bone loot from Blazebringer]
["Lagoon Saurian"] = {requiredItems = {{2157,300},{22397,6},{40407,150},{11366,100}}}, -- 300x gold nuggets + 150x star coin + 6x dream matters  +{100x ghastly dragon heads loot from ghastly dragon}
["Donkey"] = {requiredItems = {{2157,80},{22397,3},{40407,30},{13537,1}}}, -- 80x gold nuggets + 30x star coin + 3x dream matters + [1x bag of apple slices loot from Donkey spawn 2 time in day with chance 25% in Serpent Spawn Spawn]
["Uniwheel"] = {requiredItems = {{2157,100},{22397,5},{40407,60},{13938,1}}}, -- 100x gold nuggets + 60x star coin + 5x dream matters + [1x golden can of oil loot from roulette system]
["Crystal Wolf"] = {requiredItems = {{2157,200},{22397,5},{40407,60},{13536,1}}}, -- 200x gold nuggets + 60x star coin + 5x dream matters + [1x diapason loot from Crystal Wolf come from bosses raid]
["Nightdweller"] = {requiredItems = {{2157,600},{22397,8},{40407,250},{45851,1}}}, -- 600x gold nuggets + 250x star coin + 8x dream matters +[1x Nightdweller horn quest in 820+ ]
["Gorongra"] = {requiredItems = {{2157,450},{22397,4},{40407,120},{45741,1}}}, -- 450x gold nuggets + 120x star coin + 4x dream matters +[1x Gorongra bone loot from holocaust dungeon boss ]
["Golden Dragonfly"] = {requiredItems = {{2157,550},{22397,6},{40407,300},{37460,200}}}, -- 550x gold nuggets + 300x star coin + 6x dream matters  +[200x amber with a dragonflys loot from Mercenary]
["Kingly Deer"] = {requiredItems = {{2157,500},{22397,7},{40407,200},{13539,1}}}, -- 500x gold nuggets + 200x star coin + 7x dream matters + [1x golden fir cone loot from Kingly Deer]
["War Horse"] = {requiredItems = {{2157,500},{22397,7},{40407,200},{13939,1}}}, -- 500x gold nuggets + 200x star coin + 7x dream matters + [1x sugar oats loot from War Horse (boss task from Defiler )]
["Hailstorm Fury"] = {requiredItems = {{2157,800},{22397,10},{40407,400},{29005,1}}}, -- 800x gold nuggets + 400x star coin + 10x dream matters + [1x dream blossom staff loot from Flamebound Fiend boss (artifact system)]
["Dragonling"] = {requiredItems = {{2157,800},{22397,7},{40407,200},{18449,1}}}, -- 800x gold nuggets + 200x star coin + 7x dream matters + [1x decorative ribbon loot from Hellfire Warden boss (artifact system)]
["Gnarlhound"] = {requiredItems = {{2157,800},{22397,7},{40407,200},{18516,1}}}, -- 800x gold nuggets + 200x star coin + 7x dream matters + [1x golem wrench loot from shetos npc]
["Noble Lion"] = {requiredItems = {{2157,800},{22397,7},{40407,400},{38915,1}}}, -- 800x gold nuggets + 400x star coin + 7x dream matters + [1x lion ring loot from daily chest]
["Water Buffalo"] = {requiredItems = {{2157,800},{22397,7},{40407,200},{20138,1}}},-- 800x gold nuggets + 200x star coin + 7x dream matters + [1x leech loot from Lich task boss (npc dema)]
["Shadow Hart"] = {requiredItems = {{2157,800},{22397,10},{40407,500},{45786,1}}}, -- 800x gold nuggets + 500x star coin + 10x dream matters + [1x dewberry palm leaf loot from crusd chest level 800+] 
["Emerald Waccoon"] = {requiredItems = {{2157,1500},{22397,11},{40407,1500},{34642,3}}}, -- 1500x gold nuggets + 1500x star coin + 11x dream matters + [3x sapphire dust from npc in nexweaver] 
["Black Stag"] = {requiredItems = {{2157,2500},{22397,8},{40407,2000},{29001,300}}}, -- 2500x gold nuggets + 2000x star coin + 8x dream matters + [300x colourful snail shell loot from Black Stag]
["Ebony Tiger"] = {requiredItems = {{2157,1200},{22397,11},{40407,1500},{27629,5}}}, -- 1200x gold nuggets + 1500x star coin + 11x dream matters + [5x tiger eye loot from Crimson Tormentor (artifact system)]
--********STORE***********
["Carpacosaurus"] = {requiredItems = {{2157,800},{22397,8},{40407,500}}}, -- 800x gold nuggets + 500x star coin + 8x dream matters 
["Death Crawler"] = {requiredItems = {{2157,800},{22397,8},{40407,500}}}, -- 800x gold nuggets + 500x star coin + 8x dream matters 
["Azudocus"] = {requiredItems = {{2157,800},{22397,8},{40407,500}}}, -- 800x gold nuggets + 500x star coin + 8x dream matters 
["Flamesteed"] = {requiredItems = {{2157,800},{22397,8},{40407,540}}}, -- 800x gold nuggets + 540x star coin + 8x dream matters
["Jade Lion"] = {requiredItems = {{2157,1000},{22397,10},{40407,700}}}, -- 1000x gold nuggets + 700x star coin + 10x dream matters 
["Jade Pincer"] = {requiredItems = {{2157,1000},{22397,10},{40407,700}}}, -- 1000x gold nuggets + 700x star coin + 10x dream matters
["Winter King"] = {requiredItems = {{2157,1000},{22397,10},{40407,650}}}, -- 1000x gold nuggets + 650x star coin + 10x dream matters
["Doombringer"] = {requiredItems = {{2157,1000},{22397,10},{40407,600}}}, -- 1000x gold nuggets + 600x star coin + 10x dream matters 
["Tundra Rambler"] = {requiredItems = {{2157,1000},{22397,10},{40407,600}}}, -- 1000x gold nuggets + 600x star coin + 10x dream matters
["Magic Carpet"] = {requiredItems = {{2157,1000},{22397,10},{40407,600}}}, -- 1000x gold nuggets + 600x star coin + 10x dream matters
["Floating Kashmir"] = {requiredItems = {{2157,850},{22397,8},{40407,400}}},-- 850x gold nuggets + 400x star coin + 8x dream matters
["Sea Devil"] = {requiredItems = {{2157,750},{22397,7},{40407,400}}}, -- 750x gold nuggets + 400x star coin + 7x dream matters 
["Highland Yak"] = {requiredItems = {{2157,800},{22397,8},{40407,650}}}, -- 800x gold nuggets + 650x star coin + 8x dream matters 
["Sparkion"] = {requiredItems = {{2157,1000},{22397,10},{40407,650}}}, -- 1000x gold nuggets + 650x star coin + 10x dream matters 
["Glacier Vagabond"] = {requiredItems = {{2157,1000},{22397,10},{40407,550}}}, -- 1000x gold nuggets + 550x star coin + 10x dream matters
["Flying Divan"] = {requiredItems = {{2157,1000},{22397,10},{40407,700}}}, -- 1000x gold nuggets + 700x star coin + 10x dream matters 
["Void Watcher"] = {requiredItems = {{2157,1200},{22397,15},{40407,1000}}}, -- 1200x gold nuggets + 1000x star coin + 15x dream matters 
["Rune Watcher"] = {requiredItems = {{2157,1200},{22397,15},{40407,1000}}}, -- 1200x gold nuggets + 1000x star coin + 15x dream matters 
["Neon Sparkid"] = {requiredItems = {{2157,800},{22397,7},{40407,500}}}, -- 800x gold nuggets + 500x star coin + 7x dream matters 
["Rift Watcher"] = {requiredItems = {{2157,800},{22397,7},{40407,600}}}, -- 800x gold nuggets + 600x star coin + 7x dream matters 
["Ivory Fang"] = {requiredItems = {{2157,1000},{22397,11},{40407,800}}}, -- 1000x gold nuggets + 800x star coin + 11x dream matters 
["Shadow Claw"] = {requiredItems = {{2157,1200},{22397,15},{40407,1000}}}, -- 1200x gold nuggets + 1000x star coin + 15x dream matters 
["Snow Pelt"] = {requiredItems = {{2157,1200},{22397,15},{40407,1000}}}, -- 1200x gold nuggets + 1000x star coin + 15x dream matters 
["Haze"] = {requiredItems = {{2157,1000},{22397,10},{40407,700}}}, -- 1000x gold nuggets + 700x star coin + 10x dream matters 
["Siegebreaker"] = {requiredItems = {{2157,800},{22397,8},{40407,800}}}, -- 800x gold nuggets + 800x star coin + 8x dream matters
["Poisonbane"] = {requiredItems = {{2157,800},{22397,10},{40407,650}}}, -- 800x gold nuggets + 650x star coin + 10x dream matters
["Mutated Abomination"] = {requiredItems = {{2157,1000},{22397,11},{40407,700}}}, -- 1000x gold nuggets + 700x star coin + 11x dream matters 
["Mystic Raven"] = {requiredItems = {{2157,1500},{22397,20},{40407,1500}}}, -- 1500x gold nuggets + 1500x star coin + 20x dream matters
["Foxmouse"] = {requiredItems = {{2157,1500},{22397,20},{40407,1500}}}, -- 1500x gold nuggets + 1500x star coin + 20x dream matters
["Boisterous Bull"] = {requiredItems = {{2157,1500},{22397,20},{40407,1500}}}, -- 1500x gold nuggets + 1500x star coin + 20x dream matters
["Jousting Horse"] = {requiredItems = {{2157,3000},{22397,30},{40407,3000}}}, -- 3000x gold nuggets + 3000x star coin + 30x dream matters 
["Cerberus Champion"] = {requiredItems = {{2157,3000},{22397,30},{40407,3000}}}, -- 3000x gold nuggets + 3000x star coin + 30x dream matters 
["Glacier Wyrm"] = {requiredItems = {{2157,3000},{22397,30},{40407,3000}}}, -- 3000x gold nuggets + 3000x star coin + 30x dream matters  
["Bog Tyrant"] = {requiredItems = {{2157,3000},{22397,30},{40407,3000}}}, -- 3000x gold nuggets + 3000x star coin + 30x dream matters 
["Crimson Fang"] = {requiredItems = {{2157,3000},{22397,30},{40407,3000}}}, -- 3000x gold nuggets + 3000x star coin + 30x dream matters 
--********STORE*********** 
}


wingsTable = {
["Ember Wings"] =  {requiredItems = {{2157,800},{28999,9},{40407,400}}},
["Space Wings"] =  {requiredItems = {{2157,800},{28999,7},{40407,800}}},
["Demonic Skull Wings"] =  {requiredItems = {{2157,800},{28999,6},{40407,1000}}},
["Spotted Wings"] =  {requiredItems = {{2157,800},{28999,10},{40407,500}}},
["Fires Embrace Wings"] =  {requiredItems = {{2157,800},{28999,12},{40407,800}}},
["Smokey Clouds Wings"] =  {requiredItems = {{2157,600},{28999,20},{40407,1000}}},
["Skeletal Wings"] =  {requiredItems = {{2157,500},{28999,25},{40407,500}}},
["Archangel Wings"] = {requiredItems = {{2157,800},{28999,10},{40407,800}}},
["Shadow Hands Wings"] = {requiredItems = {{2157,800},{28999,7},{40407,450}}},
["Boned Dragon Wings"] = {requiredItems = {{2157,600},{28999,20},{40407,600}}},
["Feathered Wings"] = {requiredItems = {{2157,1000},{28999,20},{40407,600}}},
["Charged Wings"] = {requiredItems = {{2157,800},{28999,13},{40407,600}}},
["Feather Tipped Fairy Wings"] = {requiredItems = {{2157,800},{28999,7},{40407,1000}}},
["Blood Horns Wings"] = {requiredItems = {{2157,800},{28999,10},{40407,800}}},
["Enchanted Twig Wings"] = {requiredItems = {{2157,1000},{28999,15},{40407,1000}}},
["Hellcore Wings"] = {requiredItems = {{2157,800},{28999,10},{40407,400}}},
["Ancient Wings"] = {requiredItems = {{2157,1000},{28999,15},{40407,1000}}},
["Magma Wings"] = {requiredItems = {{2157,1000},{28999,15},{40407,1000}}},
["Butterfly Wings"] = {requiredItems = {{2157,1000},{28999,15},{40407,10000}}},
["Golden Wings"] = {requiredItems = {{2157,1500},{28999,20},{40407,1500}}},
["Menelaus blue Wings"] = {requiredItems = {{2157,1500},{28999,20},{40407,1500}}},
["Chocolate Wings"] = {requiredItems = {{2157,1500},{28999,20},{40407,1500}}}
}


auraTable = {
  ["Blood Circle"] =  {requiredItems = {{2157,600},{46139,6},{40407,600}}},
  ["Shadow Minions"] = {requiredItems = {{2157,800},{46139,9},{40407,600}}},
  ["Rising Blood Skulls"] = {requiredItems = {{2157,800},{46139,6},{40407,600}}},
  ["Blood Pool"] = {requiredItems = {{2157,1000},{46139,10},{40407,1000}}},
  ["Fierce Aura"] = {requiredItems = {{2157,800},{46139,7},{40407,800}}},
  ["Water Droplets"] =  {requiredItems = {{2157,800},{46139,7},{40407,800}}},
  ["Death Ring"] = {requiredItems = {{2157,1000},{46139,10},{40407,1000}}},
  ["Energy Aura"] ={requiredItems = {{2157,800},{46139,10},{40407,500}}},
  ["Evil Aura"] = {requiredItems = {{2157,1500},{46139,9},{40407,10}}},
  ["Angel's Crown Aura"] = {requiredItems = {{2157,500},{46139,10},{40407,1500}}},
  ["Fierce Stars Aura"] =  {requiredItems = {{2157,800},{46139,8},{40407,600}}},
  ["Fire Circle"] = {requiredItems = {{2157,800},{46139,10},{40407,1000}}},
  ["Orbs Circle"] = {requiredItems = {{2157,1500},{46139,10},{40407,1000}}},
  ["Spiritual Energy"] = {requiredItems = {{2157,800},{46139,9},{40407,800}}},
  ["Blue Aurora"] = {requiredItems = {{2157,800},{46139,9},{40407,800}}},
  ["Blue Orbs"] = {requiredItems = {{2157,650},{46139,20},{40407,450}}},
  ["Obliterating Aura"] = {requiredItems = {{2157,2000},{46139,6},{40407,200}}},
  ["Fire Bender"] = {requiredItems = {{2157,1500},{46139,7},{40407,600}}},
  ["Sacred Aura"] = {requiredItems = {{2157,450},{46139,15},{40407,1500}}},
  ["Soulfire Aura"] = {requiredItems = {{2157,500},{46139,12},{40407,1500}}},
  ["Courage Aura"] = {requiredItems = {{2157,800},{46139,13},{40407,600}}},
  ["White Flash"] = {requiredItems = {{2157,600},{46139,25},{40407,600}}},
  ["Hydrogen"] = {requiredItems = {{2157,1200},{46139,5},{40407,1200}}},
  ["Shine Effect"] = {requiredItems = {{2157,1500},{46139,9},{40407,1500}}},
  ["Pollution Aura"] = {requiredItems = {{2157,750},{46139,18},{40407,1000}}},
  ["Orbs Aura"] = {requiredItems = {{2157,2500},{46139,30},{40407,2000}}},
  ["Floating Aura"] = {requiredItems = {{2157,2500},{46139,30},{40407,2000}}}
}

shaderTable = {
["White Rage"] = {requiredItems = {{2157,1000},{46137,11},{40407,750}}},
["Green Rage"] = {requiredItems = {{2157,1000},{46137,11},{40407,750}}},
["Red Rage"] = {requiredItems = {{2157,800},{46137,8},{40407,500}}},
["Black Rage"] = {requiredItems = {{2157,500},{46137,15},{40407,500}}},
["sun"] = {requiredItems = {{2157,800},{46137,9},{40407,800}}},
["cosmos"] = {requiredItems = {{2157,1500},{46137,13},{40407,800}}},
["blood"] = {requiredItems = {{2157,1200},{46137,12},{40407,800}}},
["Night"] = {requiredItems = {{2157,800},{46137,9},{40407,600}}},
["Blue Galaxy"] = {requiredItems = {{2157,800},{46137,10},{40407,600}}},
["Retro"] = {requiredItems = {{2157,1000},{46137,11},{40407,1000}}},
["Galaxy Colors"] = {requiredItems = {{2157,1000},{46137,11},{40407,750}}},
["Shimmering"] = {requiredItems = {{2157,800},{46137,8},{40407,750}}},
["Drunk"] = {requiredItems = {{2157,450},{46137,20},{40407,600}}},
["stars"] = {requiredItems = {{2157,1200},{46137,8},{40407,600}}},
["gold"] = {requiredItems = {{2157,600},{46137,15},{40407,600}}},
["rainbow"] = {requiredItems = {{2157,800},{46137,15},{40407,800}}},
["static"] = {requiredItems = {{2157,800},{46137,9},{40407,800}}},
["purplesky"] = {requiredItems = {{2157,1500},{46137,13},{40407,800}}},
["camouflage"] = {requiredItems = {{2157,950},{46137,9},{40407,650}}},
["ice"] = {requiredItems = {{2157,800},{46137,10},{40407,650}}},
["purpleneon"] = {requiredItems = {{2157,800},{46137,10},{40407,650}}},
["glitch"] = {requiredItems = {{2157,750},{46137,8},{40407,1500}}},
["Galaxy"] = {requiredItems = {{2157,750},{46137,10},{40407,1500}}},
["Circle Shine"] = {requiredItems = {{2157,350},{46137,10},{40407,2000}}},
["Flaming"] = {requiredItems = {{2157,2500},{46137,20},{40407,350}}},
["Energizer"] = {requiredItems = {{2157,600},{46137,25},{40407,450}}},
["Dortmond"] = {requiredItems = {{2157,800},{46137,35},{40407,650}}},
["Dark Energy"] = {requiredItems = {{2157,2000},{46137,12},{40407,2000}}},
["Vampiric Energy"] = {requiredItems = {{2157,1200},{46137,30},{40407,1000}}},
["Electric Phantom"] = {requiredItems = {{2157,2000},{46137,20},{40407,1000}}},
["Vampiric"] =  {requiredItems = {{2157,2000},{46137,15},{40407,2000}}},
["Enterprise"] = {requiredItems = {{2157,1000},{46137,30},{40407,1000}}},
["Grape Ozeus"] = {requiredItems = {{2157,2000},{46137,10},{40407,2000}}},
["Confused"] = {requiredItems = {{2157,1500},{46137,30},{40407,2000}}}
}


birdsTable = {
  ["Spectre"] = {requiredItems = {{2157,2000},{42183,25},{40407,1500}}},
  ["Esabon"] = {requiredItems = {{2157,2000},{42183,25},{40407,1500}}},
  ["Green Bat"] = {requiredItems = {{2157,2000},{42183,25},{40407,1500}}},
  ["Ynremr"] = {requiredItems = {{2157,2000},{42183,25},{40407,1500}}},
  ["Bast"] = {requiredItems = {{2157,2000},{42183,25},{40407,1500}}},
  ["Lorenna"] = {requiredItems = {{2157,2000},{42183,25},{40407,1500}}},
  ["Iatosr"] = {requiredItems = {{2157,2000},{42183,25},{40407,1500}}},
  ["Flamebringer"] = {requiredItems = {{2157,4000},{42183,40},{40407,4000}}},
  ["Magmortar"] = {requiredItems = {{2157,4000},{42183,30},{40407,4000}}}
  }