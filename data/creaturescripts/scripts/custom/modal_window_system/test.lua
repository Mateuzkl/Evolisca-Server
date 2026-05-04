function onModalWindow(cid, modalWindowId, buttonId, choiceId)
  if modalWindowId ~= 1 or buttonId == 2 then
    return false
  end

    if choiceId == 1 then -- steel
    if buttonId == 1 then
      local outfitList = {
        { name = "Citizen"},{ name = "Hunter"},{ name = "Mage"},{ name = "Nobleman"},{ name = "Noble"},{ name = "Summoner"},{ name = "Warrior"},{ name = "Barbarian"},
        { name = "Druid"}, { name = "Wizard"}, { name = "Oriental"}, { name = "Pirate"}, { name = "Assassin"}, { name = "Beggar"}, { name = "Shaman"}, { name = "Norse"}, 
        { name = "Nightmare"}, { name = "Jester"}, { name = "Brotherhood"}, { name = "Demonhunter"}, { name = "Yalaharian"}, { name = "Warmaster"}, { name = "Wayfarer"}, { name = "Soil Guardian"}, 
        { name = "Glooth Engineer"}, { name = "Rascoohan"}, { name = "Golden"}, { name = "Retro Warrior"}, { name = "Retro Summoner"}, { name = "Retro Mage"}, { name = "Retro Knight"}, { name = "Retro Hunter"}, 
        { name = "Retro Citizen"}, { name = "Poltergeist"}, { name = "Revenant"}, { name = "Rune Master"}, { name = "Merry Garb"}, { name = "Dragon Slayer"}, { name = "Conjurer"}, { name = "Sea Dog"}, 
        { name = "Pumpkin Mummy"}, { name = "Winter Warden"}, { name = "Pharaoh"}, { name = "Entrepreneur"}, { name = "Deepling"}, { name = "Demon"}, { name = "Cave Explorer"}, { name = "Dream Warden"}, 
        { name = "Lupine Warden"}, { name = "Chaos Acolyte"}, { name = "Death Herald"}, { name = "Ranger"}, { name = "Philosopher"}, { name = "Evoker"}, { name = "Hand of the Inquisition"}, { name = "Siege Master"},
        { name = "Void Master"}, { name = "Crown"}, { name = "Dwarf"}, { name = "Elfe"}, { name = "Battle Mage"}, { name = "Festive"}, { name = "Mythical Elf"}, { name = "Ghost Blade"}, 
        { name = "Formal Dress"}, { name = "Jouster"}, { name = "Moth Cape"}, { name = "Black Outfit"}, { name = "Grove Keeper"}, { name = "Percht Raider"}, { name = "Dream Warrior"}, { name = "Sinister Archer"},
        { name = "Discoverer"}, { name = "Makeshift Warrior"}, { name = "Mercenary"}, { name = "Sun Priest"}, { name = "Herbalist"}, { name = "Trophy Hunter"}, { name = "Arena Champion"}, { name = "Puppeteer"}, 
        { name = "Ceremonial Garb"}, { name = "Beastmaster"}, { name = "Champion"}, { name = "Jersey"}, { name = "Insectoid"}, { name = "Rift Warrior"}, { name = "Recruiter"}, { name = "Seaweaver"},
        { name = "Elementalist"}, { name = "Afflicted"}, { name = "Crystal Warlord"}, { name = "The King"}, { name = "Frost Tracer"}, { name = "Gorvash"}, { name = "Draccoon Herald"}, { name = "Saga"}, 
        { name = "Power Rangers"}, { name = "Super Knight"}, { name = "The Killer"}, { name = "Arbalester"}, { name = "Fencer"}, { name = "Percht Raider"}, { name = "Makeshift Warrior"}, { name = "Formal Dress"},
        { name = "Shadowlotus Disciple"}, { name = "Ghost Blade"}, { name = "Dragon Knight"}, { name = "Legendary Warrior"}, { name = "Darklight Evoker"}, { name = "Flamefury Mage"}, { name = "Ancient Aucar"}, { name = "Little Angel"}, 
        { name = "Little Devil"}, { name = "Armoured Archer"}, { name = "Decaying Defender"}, { name = "Nordic Chieftain"}, { name = "Fire-Fighter"}, { name = "Demon Lord"},
      } 

      local availableOutfits = {}
      for i, outfits in ipairs(outfitList) do
        local outfit_id = GetOutfitId(outfits.name)
        local hasOutfit = canPlayerWearOutfitId(cid, outfit_id)
        
        if not hasOutfit then
          table.insert(availableOutfits, outfits.name)
        end
      end

      if #availableOutfits > 0 then
        local ss = doCreateModalwindow(2, "Outfits List", "Here you can view the outfits you haven't completed yet.")

        for i, outfitName in ipairs(availableOutfits) do
          doModalWindowAddChoice(ss, i, outfitName)
        end

        doModalWindowAddButton(ss, 100, "Close")
        doModalWindowSetDefaultEnterButton(ss, 100)
        doModalWindowSetDefaultEscapeButton(ss, 100)

        doModalWindowSendToPlayer(ss, cid)
      else
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You already have all outfits available.")
      end
    end

    elseif choiceId == 2 then -- bronze
    if buttonId == 1 then
      local mountlist = {
        { name = "Widow Queen" },{ name = "Racing Bird" },{ name = "War Bear" },{ name = "Black Sheep" },{ name = "Midnight Panther" },{ name = "Draptor" },{ name = "Titanica" },{ name = "Tin Lizzard" },{ name = "Blazebringer" },{ name = "Rapid Boar" },{ name = "Stampor" },{ name = "Undead Cavebear" },{ name = "Donkey" },{ name = "Tiger Slug" },{ name = "Uniwheel" },{ name = "Crystal Wolf" },{ name = "War Horse" },{ name = "Kingly Deer" },{ name = "Tamed Panda" },{ name = "Dromedary" },{ name = "Scorpion King" },{ name = "Rented Horse" },{ name = "Armoured War Horse" },{ name = "Shadow Draptor" },{ name = "Lady Bug" },{ name = "Manta Ray" },{ name = "Ironblight" },{ name = "Magma Crawler" },{ name = "Dragonling" },{ name = "Gnarlhound" },{ name = "Crimson Ray" },{ name = "Steelbeak" },{ name = "Water Buffalo" },{ name = "Tombstinger" },{ name = "Platesaurian" },{ name = "Ursagrodon" },{ name = "The Hellgrip" },{ name = "Noble Lion" },{ name = "Desert King" },{ name = "Shock Head" },{ name = "Walker" },{ name = "Azudocus" },{ name = "Carpacosaurus" },{ name = "Death Crawler" },{ name = "Flamesteed" },{ name = "Jade Lion" },{ name = "Jade Pincer" },{ name = "Nethersteed" },{ name = "Tempest" },{ name = "Winter King" },{ name = "Doombringer" },{ name = "Woodland Prince" },{ name = "Hailstorm Fury" },{ name = "Siegebreaker" },{ name = "Poisonbane" },{ name = "Blackpelt" },{ name = "Golden Dragonfly" },{ name = "Steel Bee" },{ name = "Copper Fly" },{ name = "Tundra Rambler" },{ name = "Highland Yak" },{ name = "Glacier Vagabond" },{ name = "Flying Divan" },{ name = "Magic Carpet" },{ name = "Floating Kashmir" },{ name = "Ringtail Waccoon" },{ name = "Night Waccoon" },{ name = "Emerald Waccoon" },{ name = "Glooth Glider" },{ name = "Shadow Hart" },{ name = "Black Stag" },{ name = "Emperor Deer" },{ name = "Flitterkatzen" },{ name = "Venompaw" },{ name = "Batcat" },{ name = "Sea Devil" },{ name = "Coralripper" },{ name = "Plumfish" },{ name = "Gorongra" },{ name = "Noctungra" },{ name = "Silverneck" },{ name = "Slagsnare" },{ name = "Nightstinger" },{ name = "Razorcreep" },{ name = "Rift Runner" },{ name = "Nightdweller" },{ name = "Frostflare" },{ name = "Cinderhoof" },{ name = "Mouldpincer" },{ name = "Bloodcurl" },{ name = "Leafscuttler" },{ name = "Sparkion" },{ name = "Swamp Snapper" },{ name = "Mould Shell" },{ name = "Reed Lurker" },{ name = "Neon Sparkid" },{ name = "Vortexion" },{ name = "Ivory Fang" },{ name = "Shadow Claw" },{ name = "Snow Pelt" },{ name = "Jackalope" },{ name = "Dreadhare" },{ name = "Wolpertinger" },{ name = "Stone Rhino" },{ name = "Gold Sphinx" },{ name = "Emerald Sphinx" },{ name = "Shadow Sphinx" },{ name = "Jungle Saurian" },{ name = "Ember Saurian" },{ name = "Lagoon Saurian" },{ name = "Blazing Unicorn" },{ name = "Arctic Unicorn" },{ name = "Prismatic unicorn" },{ name = "Cranium Spider" },{ name = "Cave Tarantula" },{ name = "Gloom Widow" },{ name = "Mole" },{ name = "Marsh Toad" },{ name = "Sanguine Frog" },{ name = "Toxic Toad" },{ name = "Ebony Tiger" },{ name = "Feral Tiger" },{ name = "Jungle Tiger" },{ name = "Fleeting Knowledge" },{ name = "Tawny Owl" },{ name = "Snowy Owl" },{ name = "Boreal Owl" },{ name = "Lacewing Moth" },{ name = "Hibernal Moth" },{ name = "Cold Percht Sleigh" },{ name = "Bright Percht Sleigh" },{ name = "Dark Percht Sleigh" },{ name = "Festive Snowman" },{ name = "Muffled Snowman" },{ name = "Caped Snowman" },{ name = "Rabbit Rickshaw" },{ name = "Bunny Dray" },{ name = "Cony Cart" },{ name = "River Crocovile" },{ name = "Swamp Crocovile" },{ name = "Nightmarish Crocovile" },{ name = "Gryphon" },{ name = "Jousting Eagle" },{ name = "Cerberus Champion" },{ name = "Cold Percht Sleigh Variant" },{ name = "Bright Percht Sleigh Variant" },{ name = "Dark Percht Sleigh Variant" },{ name = "Cold Percht Sleigh Final" },{ name = "Bright Percht Sleigh Final" },{ name = "Dark Percht Sleigh Final" },{ name = "Battle Badger" },{ name = "Ether Badger" },{ name = "Zaoan Badger" },{ name = "Blue Rolling Barrel" },{ name = "Red Rolling Barrel" },{ name = "Green Rolling Barrel" },{ name = "Floating Sage" },{ name = "Floating Scholar" },{ name = "Floating Augur" },{ name = "Haze" },{ name = "Antelope" },{ name = "Snow Strider" },{ name = "Dusk Pryer" },{ name = "Dawn Strayer" },{ name = "Spectral Horse" },{ name = "Savanna Ostrich" },{ name = "Coral Rhea" },{ name = "Eventide Nandu" },{ name = "Voracious Hyaena" },{ name = "Cunning Hyaena" },{ name = "Scruffy Hyaena" },{ name = "White Lion" },{ name = "Krakoloss" },{ name = "Merry Mammoth" },{ name = "Holiday Mammoth" },{ name = "Festive Mammoth" },{ name = "Void Watcher" },{ name = "Rune Watcher" },{ name = "Rift Watcher" },{ name = "Emerald Raven" },{ name = "Radiant Raven" },{ name = "Mystic Raven" },{ name = "Jousting Horse" },{ name = "Mutated Abomination" },{ name = "Winterstride" },{ name = "Spectral Gray Horse" },{ name = "Spirit of Purity" },{ name = "Singeing Steed" },{ name = "Foxmouse" },{ name = "Darkfire Devourer" },{ name = "Boisterous Bull" },{ name = "Surly Steer" },{ name = "Ink Spotted Koi" },{ name = "Tangerine Flecked Koi" },{ name = "Brass Speckled Koi" },{ name = "Bogwurm" },{ name = "Cinnamon Ibex" },{ name = "Mint Ibex" },{ name = "Obsidian Shrine" },{ name = "Jade Shrine" },{ name = "Poppy Ibex" },{ name = "Topaz Shrine" },{ name = "Doom Skull" }}
        local availableMounts = {}
        for i, mounts in ipairs(mountlist) do
          local mount_id = GetMountId(mounts.name)
          local hasMount = canPlayerRideMount(cid, mount_id)
          
          if not hasMount then
            table.insert(availableMounts, mounts.name)
          end
        end

        if #availableMounts > 0 then
          local ss1 = doCreateModalwindow(3, "Mounts List", "Here you can view the mounts you haven't unlocked yet.")

          for i, mountName in ipairs(availableMounts) do
            doModalWindowAddChoice(ss1, i, mountName)
          end

          doModalWindowAddButton(ss1, 100, "Close")
          doModalWindowSetDefaultEnterButton(ss1, 100)
          doModalWindowSetDefaultEscapeButton(ss1, 100)

          doModalWindowSendToPlayer(ss1, cid)
        else
          doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You already have all mounts available.")
        end
      end

    elseif choiceId == 3 then -- leather
    if buttonId == 1 then
      local wingslist = {{name = "Ember Wings"}, {name = "Space Wings"}, {name = "Demonic Skull Wings"},{ name = "Spotted Wings"}, {name = "Fires Embrace Wings"}, {name = "Smokey Clouds Wings"}, {name = "Skeletal Wings"}, {name = "Archangel Wings"}, {name = "Shadow Hands Wings"}, {name = "Boned Dragon Wings"},{name = "Feathered Wings"},{ name = "Charged Wings"},{name = "Feather Tipped Fairy Wings"},{name = "Blood Horns Wings"},{name = "Enchanted Twig Wings"},{ name = "Hellcore Wings"},{name = "Ancient Wings"},{name = "Magma Wings"},{name = "Butterfly Wings"},{name = "Angel Wings"},{name = "Parrot Wings"},{name = "Red Diamond Wings"},{name = "Energy Wings"},{name = "Bora Wings"},{name = "Green Crystal Wings"},{name = "Golden Wings"},{name = "Menelaus blue Wings"},{name = "Chocolate Wings"},{name = "Rainbow Wings"},{name = "Electromagnetic Wings"},{name = "Electric Wings"},{name = "Steel Wings"}}
      local availableWings = {}
      for i, wings in ipairs(wingslist) do
        local wing_id = GetWingsId(wings.name)
        local hasWing = canPlayerWearWing(cid, wing_id)
        
        if not hasWing then
          table.insert(availableWings, wings.name)
        end
      end

      if #availableWings > 0 then
        local ss2 = doCreateModalwindow(4, "Wings List", "Here you can view the wings you haven't unlocked yet.")

        for i, wingName in ipairs(availableWings) do
          doModalWindowAddChoice(ss2, i, wingName)
        end

        doModalWindowAddButton(ss2, 100, "Close")
        doModalWindowSetDefaultEnterButton(ss2, 100)
        doModalWindowSetDefaultEscapeButton(ss2, 100)

        doModalWindowSendToPlayer(ss2, cid)
      else
    -- If no shaders are available, send a message
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You already have all wings available.")
  end
end

    elseif choiceId == 4 then -- iron
    if buttonId == 1 then
      local auralist = {{ name = "Blood Circle" },{ name = "Shadow Minions" },{ name = "Rising Blood Skulls" },{ name = "Blood Pool" },{ name = "Fierce Aura" },{ name = "Water Droplets" },{ name = "Death Ring" },{ name = "Energy Aura" },{ name = "Evil Aura" },{ name = "Angel's Crown Aura" },{ name = "Fierce Stars Aura" },{ name = "Fire Circle" },{ name = "Orbs Circle" },{ name = "Spiritual Energy" },{ name = "Blue Aurora" },{ name = "Blue Orbs" },{ name = "Obliterating Aura" },{ name = "Fire Bender" },{ name = "Sacred Aura" },{ name = "Soulfire Aura" },{ name = "Courage Aura" },{ name = "White Flash" },{ name = "Hydrogen" },{ name = "Shine Effect" },{ name = "Pollution Aura" },{ name = "Electric Aura" },{ name = "Green Crystal Aura" },{ name = "Red Diamond Aura" },{ name = "Bora Aura" },{ name = "Orbs Aura" },{ name = "Amaterasu Aura" },{ name = "Electromagnetic Aura" },{ name = "Floating Aura" },{ name = "Energy Balls Aura" },{ name = "Heavenly Aura" },{ name = "Red Radiant Aura" }}
      local availableAuras = {}
      for i, auras in ipairs(auralist) do
        local aura_id = GetAurasId(auras.name)
        local hasAura = canPlayerWearAura(cid, aura_id)
        
        if not hasAura then
          table.insert(availableAuras, auras.name)
        end
      end

      if #availableAuras > 0 then
        local ss3 = doCreateModalwindow(5, "Auras List", "Here you can view the auras you haven't unlocked yet.")

        for i, auraName in ipairs(availableAuras) do
          doModalWindowAddChoice(ss3, i, auraName)
        end

        doModalWindowAddButton(ss3, 100, "Close")
        doModalWindowSetDefaultEnterButton(ss3, 100)
        doModalWindowSetDefaultEscapeButton(ss3, 100)

        doModalWindowSendToPlayer(ss3, cid)
      else
    -- If no shaders are available, send a message
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You already have all auras available.")
  end
end

   elseif choiceId == 5 then -- iron
   if buttonId == 1 then
    local shaderlist = {{ name = "White Rage" },{ name = "Green Rage" },{ name = "Red Rage" },{ name = "Black Rage" },{ name = "sun" },{ name = "cosmos" },{ name = "blood" },{ name = "Night" },{ name = "Blue Galaxy" },{ name = "Retro" },{ name = "Galaxy Colors" },{ name = "Shimmering" },{ name = "Drunk" },{ name = "stars" },{ name = "gold" },{ name = "rainbow" },{ name = "static" },{ name = "purplesky" },{ name = "camouflage" },{ name = "ice" },{ name = "purpleneon" },{ name = "glitch" },{ name = "Galaxy" },{ name = "Circle Shine" },{ name = "Flaming" },{ name = "Charged Venom" },{ name = "Dark Energy" },{ name = "Vampiric Energy" },{ name = "Electric Phantom" },{ name = "Vampiric" },{ name = "Enterprise" },{ name = "Cinetic" },{ name = "Grape Ozeus" },{ name = "Confused" },{ name = "Energizer" },{ name = "Dortmond" },{ name = "Bloohs" }}
    local availableShaders = {}

    for i, shaders in ipairs(shaderlist) do
      local shader_id = GetShaderId(shaders.name)
      local hasShader = canPlayerWearShader(cid, shader_id)

      if not hasShader then
        table.insert(availableShaders, shaders.name)
      end
    end

    if #availableShaders > 0 then
      local ss4 = doCreateModalwindow(6, "Shader List", "Here you can view the shaders you haven't unlocked yet")

      for i, shaderName in ipairs(availableShaders) do
        doModalWindowAddChoice(ss4, i, shaderName)
      end

      doModalWindowAddButton(ss4, 100, "Close")
      doModalWindowSetDefaultEnterButton(ss4, 100)
      doModalWindowSetDefaultEscapeButton(ss4, 100)

      doModalWindowSendToPlayer(ss4, cid)
    else
    -- If no shaders are available, send a message
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You already have all shaders available.")
  end


end
end

return true
end