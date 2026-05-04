local config = {
  storage = PlayerStorageKeys.first_items_storage,
  items = {}
}

function onLogin(cid)
  if getPlayerStorageValue(cid, config.storage) < 1 then

    for _, id in ipairs(config.items) do
      doPlayerAddItem(cid, id, 1)
    end

    -- All Vocation
    -- BackPack -- Rope -- in Backpack
    doAddContainerItem(doPlayerAddItem(cid, 1988, 1), 2120, 1)
    -- Plate Armor -- Body
    doPlayerAddItem(cid, 2463, 1)
    -- Steel Helmet -- Head
    doPlayerAddItem(cid, 2457, 1)
    -- Dwarven Shield -- Right Hand
    doPlayerAddItem(cid, 2525, 1)

    -- Sorcerer (Weapon) -- Hand
    if isSorcerer(cid) then
      doPlayerAddItem(cid, 7620, 20)
      doPlayerAddItem(cid, 2190, 1) -- Amber Wand -- Left Hand
    -- Druid (Weapon) -- Hand
    elseif isDruid(cid) then
      doPlayerAddItem(cid, 7620, 20)
      doPlayerAddItem(cid, 2190, 1) -- Amber Wand -- Left Hand
    -- Paladin - Warrior (Weapon) -- Hand
    -- Knight (Weapon) -- Hand
    elseif isKnight(cid) then
      doPlayerAddItem(cid, 2392, 1) -- Fire Sword -- Left Hand
    end

    -- All Vocation
    -- Plate Legs -- in Feet
    doPlayerAddItem(cid, 2647, 1)
    -- Leather Boots -- in Boots
    doPlayerAddItem(cid, 2643, 1)
    -- Amulet of Loss -- in Necklacke
    doPlayerAddItem(cid, 2173, 1)
    -- Magical Torch -- in Ammo Slot
    doPlayerAddItem(cid, 10944, 1)
    -- Shovel -- in Backpack
    doPlayerAddItem(cid, 2554, 1)
    -- Crystal Ring -- in Ring
    doPlayerAddItem(cid, 2124, 1)
    -- Crystal Coin -- in Backpack
    doPlayerAddItem(cid, 2160, 10)
    doPlayerAddItem(cid, 40965, 1) -- charm
    -- Brown Mushroom -- in Backpack
    doPlayerAddItem(cid, 2789, 10)

    -- Knight (Weapon) -- in Backpack
    if isKnight(cid) then
      doPlayerAddItem(cid, 7588, 20)
    end
    -- Paladin (Weapon) -- in Backpack
    if isPaladin(cid) then
      doPlayerAddItem(cid, 2455, 1) -- Crossbow
      doPlayerAddItem(cid, 8472, 20)
    end

    setPlayerStorageValue(cid, config.storage, 1)
    setPlayerStorageValue(cid, PlayerStorageKeys.player_death_count, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.player_kill_count, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_chance, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage_potion, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_orb, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_potion, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_potion, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.healin_crease, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.healin_crease_potion, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.dodge, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_chance, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.reset_talent, 1)
    setPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_amount, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.manaleech_chance, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.manaleech_amount, 0)
  end
  return true
end
