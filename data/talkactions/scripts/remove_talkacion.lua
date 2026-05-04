function onSay(cid, words, param)
    if getPlayerGroupId(cid) < 5 then
        return doPlayerSendCancel(cid, "You are not authorized to run this command.")
    end

    doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "⚠ Full server reset in progress...")

    -- Reset player stats, position, promotion, and stamina
    db.executeQuery([[
        UPDATE `players` SET
            `level` = 8,
            `experience` = 4200,
            `maglevel` = 0,
            `manaspent` = 0,
            `health` = 185,
            `healthmax` = 185,
            `mana` = 35,
            `manamax` = 35,
            `balance` = 0,
            `rank_id` = 0,
            `guildnick` = '',
            `promotion` = 0,
            `stamina` = 151200000,
            `posx` = 1000,
            `posy` = 1000,
            `posz` = 7
    ]])

    -- Reset player skills
    db.executeQuery("UPDATE `player_skills` SET `value` = 10, `count` = 0;")

    -- Remove player items
    db.executeQuery("DELETE FROM `player_items`;")
    db.executeQuery("DELETE FROM `player_depotitems`;")

    -- Remove player and account storage
    db.executeQuery("DELETE FROM `player_storage`;")
    db.executeQuery("DELETE FROM `account_storage`;")

    -- Remove deaths
    db.executeQuery("DELETE FROM `player_deaths`;")
    db.executeQuery("DELETE FROM `killers`;")
    db.executeQuery("DELETE FROM `environment_killers`;")
    db.executeQuery("DELETE FROM `player_killers`;")

    -- Remove guilds
    db.executeQuery("DELETE FROM `guild_wars`;")
    db.executeQuery("DELETE FROM `guild_invites`;")
    db.executeQuery("DELETE FROM `guild_ranks`;")
    db.executeQuery("DELETE FROM `guilds`;")

    -- Remove charms
    db.executeQuery("DELETE FROM `player_charms`;")

    -- Remove houses
    db.executeQuery("UPDATE `houses` SET `owner` = 0;")
    db.executeQuery("DELETE FROM `tile_items` WHERE `tile_id` IN (SELECT `id` FROM `tiles` WHERE `house_id` > 0);")
    db.executeQuery("DELETE FROM `tiles` WHERE `house_id` > 0;")

    -- Reset premium and points
    db.executeQuery([[
        UPDATE `accounts` SET
            `premdays` = 0,
            `lastday` = 0,
            `points` = 0,
            `premium_points` = 0
    ]])

    doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "✅ Full server reset completed successfully.")
    print("[Server Reset] Executed by: " .. getCreatureName(cid))
    return true
end
