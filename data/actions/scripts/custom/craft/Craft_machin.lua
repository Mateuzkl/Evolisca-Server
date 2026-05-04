function onUse(cid, item, fromPosition, itemEx, toPosition)
  if (exhaustion.check(cid, 17102)) then
		doPlayerPopupFYI(cid, "You will be able to use the crafting machine again in  "..exhaustion.get(cid, 17102).." seconds.")
		return true
   end
   exhaustion.set(cid, 17102, 3)
  local craftItems = {
    {id = 36404, name = "Magic Level", tooltip = "", 
      required = {
        {943, 5, getPlayerItemCount(cid,8301)},
        {944, 5, getPlayerItemCount(cid,8302)},
        {945, 5, getPlayerItemCount(cid,8303)},
        {947, 5, getPlayerItemCount(cid,8305)},
        {5880, 5, getPlayerItemCount(cid,5880)},
        {3040, 10, getPlayerItemCount(cid,2157)}
      }},
      {id = 36405, name = "Melee Fighting", tooltip = "", 
        required = {
          {943, 5, getPlayerItemCount(cid,8301)},
          {944, 5, getPlayerItemCount(cid,8302)},
          {945, 5, getPlayerItemCount(cid,8303)},
          {947, 5, getPlayerItemCount(cid,8305)},
          {5880, 5, getPlayerItemCount(cid,5880)},
          {3040, 10, getPlayerItemCount(cid,2157)}
        }},
          {id = 36406, name = "Distance Fighting", tooltip = "", 
            required = {
              {943, 5, getPlayerItemCount(cid,8301)},
              {944, 5, getPlayerItemCount(cid,8302)},
              {945, 5, getPlayerItemCount(cid,8303)},
              {947, 5, getPlayerItemCount(cid,8305)},
              {5880, 5, getPlayerItemCount(cid,5880)},
              {3040, 10, getPlayerItemCount(cid,2157)}
            }},
            {id = 36410, name = "Health Regeneration", tooltip = "", 
              required = {
                {943, 10, getPlayerItemCount(cid,8301)},
                {944, 10, getPlayerItemCount(cid,8302)},
                {945, 10, getPlayerItemCount(cid,8303)},
                {947, 10, getPlayerItemCount(cid,8305)},
                {5880, 10, getPlayerItemCount(cid,5880)},
                {3040, 10, getPlayerItemCount(cid,2157)}
              }},
              {id = 36411, name = "Mana Regeneration", tooltip = "", 
                required = {
                  {943, 10, getPlayerItemCount(cid,8301)},
                  {944, 10, getPlayerItemCount(cid,8302)},
                  {945, 10, getPlayerItemCount(cid,8303)},
                  {947, 10, getPlayerItemCount(cid,8305)},
                  {5880, 10, getPlayerItemCount(cid,5880)},
                  {3040, 10, getPlayerItemCount(cid,2157)}
                }},
                {id = 3081, name = "Stone Skin Amulet", tooltip = "", 
                required = {
                  {943, 10, getPlayerItemCount(cid,8301)},
                  {944, 10, getPlayerItemCount(cid,8302)},
                  {945, 10, getPlayerItemCount(cid,8303)},
                  {947, 10, getPlayerItemCount(cid,8305)},
                  {5880, 10, getPlayerItemCount(cid,5880)},
                  {3040, 10, getPlayerItemCount(cid,2157)}
                }},
                {id = 3048, name = "Might Ring", tooltip = "sdsdsdsdsdsds", 
                required = {
                  {943, 10, getPlayerItemCount(cid,8301)},
                  {944, 10, getPlayerItemCount(cid,8302)},
                  {945, 10, getPlayerItemCount(cid,8303)},
                  {947, 10, getPlayerItemCount(cid,8305)},
                  {5880, 10, getPlayerItemCount(cid,5880)},
                  {3040, 10, getPlayerItemCount(cid,2157)}
                }},
              }
              local state = getCreatureStorage(cid, PlayerStorageKeys.craft_pick_quest)
              if(state <= 0) then
             return true , doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"You need to complete this quest in order to access this machine.")
      end

              local crafting_skill = getPlayerSkillLevel(cid, SKILL_FIST)
        
              doSendPlayerExtendedOpcode(cid,8, json.encode({action = "openCraftWindow", data = craftItems}))

              return true
            end