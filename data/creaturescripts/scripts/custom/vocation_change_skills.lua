function onLogin(cid)
         local playerVoc = getPlayerVocation(cid)
        local change_vocation_active = getPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_skills)

        if (playerVoc == 1 or playerVoc == 5 or playerVoc == 9) and change_vocation_active == 1 then
          doPlayerSetMagicLevel(cid, 85)
          setPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_skills, 0)

        elseif (playerVoc == 2 or playerVoc == 6 or playerVoc == 10) and change_vocation_active == 1 then
          doPlayerSetMagicLevel(cid, 85)
          setPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_skills, 0)

        elseif (playerVoc == 3 or playerVoc == 7 or playerVoc == 11) and change_vocation_active == 1 then
          doPlayerSetMagicLevel(cid, 25)
          doPlayerSetSkillLevel(cid, SKILL_DISTANCE, 95)
          doPlayerSetSkillLevel(cid, SKILL_SHIELD, 75)
          setPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_skills, 0)

        elseif (playerVoc == 4 or playerVoc == 8 or playerVoc == 12) and change_vocation_active == 1 then
          doPlayerSetMagicLevel(cid, 9)
          doPlayerSetSkillLevel(cid, SKILL_SWORD, 90)
          doPlayerSetSkillLevel(cid, SKILL_SHIELD, 90)
          setPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_skills, 0)
        end
          return true
end