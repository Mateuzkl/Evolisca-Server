////////////////////////////////////////////////////////////////////////
// OpenTibia - an opensource roleplaying game
////////////////////////////////////////////////////////////////////////
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program.  If not, see <http://www.gnu.org/licenses/>.
////////////////////////////////////////////////////////////////////////

#ifndef __ITEM__
#define __ITEM__
#include "otsystem.h"

#include <libxml/xmlmemory.h>
#include <libxml/parser.h>

#include "thing.h"
#include "itemattributes.h"

#include "items.h"
#include "raids.h"

class Creature;
class Player;

class Container;
class Depot;

class TrashHolder;
class Mailbox;

class Teleport;
class MagicField;

class Door;
class BedItem;

enum ITEMPROPERTY
{
	BLOCKSOLID = 0,
	HASHEIGHT,
	BLOCKPROJECTILE,
	BLOCKPATH,
	ISVERTICAL,
	ISHORIZONTAL,
	MOVABLE,
	IMMOVABLEBLOCKSOLID,
	IMMOVABLEBLOCKPATH,
	IMMOVABLENOFIELDBLOCKPATH,
	NOFIELDBLOCKPATH,
	SUPPORTHANGABLE,
	FLOORCHANGEDOWN,
	FLOORCHANGEUP
};

enum TradeEvents_t
{
	ON_TRADE_TRANSFER,
	ON_TRADE_CANCEL,
};

enum ItemDecayState_t
{
	DECAYING_FALSE = 0,
	DECAYING_TRUE,
	DECAYING_PENDING
};

enum AttrTypes_t
{
	ATTR_END = 0,
	//ATTR_DESCRIPTION = 1,
	//ATTR_EXT_FILE = 2,
	ATTR_TILE_FLAGS = 3,
	ATTR_ACTION_ID = 4,
	ATTR_UNIQUE_ID = 5,
	ATTR_TEXT = 6,
	ATTR_DESC = 7,
	ATTR_TELE_DEST = 8,
	ATTR_ITEM = 9,
	ATTR_DEPOT_ID = 10,
	//ATTR_EXT_SPAWN_FILE = 11,
	ATTR_RUNE_CHARGES = 12,
	//ATTR_EXT_HOUSE_FILE = 13,
	ATTR_HOUSEDOORID = 14,
	ATTR_COUNT = 15,
	ATTR_DURATION = 16,
	ATTR_DECAY_TIMESTAMP = 17,
	ATTR_WRITTENDATE = 18,
	ATTR_WRITTENBY = 19,
	ATTR_SLEEPERGUID = 20,
	ATTR_SLEEPSTART = 21,
	ATTR_CHARGES = 22,
	ATTR_CONTAINER_ITEMS = 23,
	ATTR_NAME = 30,
	ATTR_PLURALNAME = 31,
	ATTR_ATTACK = 33,
	ATTR_EXTRAATTACK = 34,
	ATTR_DEFENSE = 35,
	ATTR_EXTRADEFENSE = 36,
	ATTR_ARMOR = 37,
	ATTR_ATTACKSPEED = 38,
	ATTR_HITCHANCE = 39,
	ATTR_SHOOTRANGE = 40,
	ATTR_ARTICLE = 41,
	ATTR_SCRIPTPROTECTED = 42,
	ATTR_DUALWIELD = 43,
	ATTR_CRITICALHITCHANCE = 44,
	ATTR_IMMUNE = 45,
	ATTR_LIFELEECH = 46,
	ATTR_MANALEECH = 47,
	ATTR_CRITICALHITDAMAGE = 48,
	ATTR_DAMAGEINCREASE = 49,
	ATTR_DAMAGEREDUCTION = 50,
	ATTR_DODGE = 51,
	ATTR_MOREWEAPONATTACK = 52,
	ATTR_HEALINGRUNEINCREASE = 53,
	ATTR_DAMAGEPENETRATION = 54,
	ATTR_RARITY = 55,
	ATTR_SUPG = 56,
	ATTR_NUPG = 57,
	ATTR_PRICE = 58,
	ATTR_CRAFT = 59,
	ATTR_CRAFTSET = 60,
	ATTR_WAVES = 61,
	ATTR_MANARUNEINCREASE = 62,
	ATTR_ARMORBLOCKPHYSICAL = 63,
	ATTR_MANACOSTREDUCTION = 64,
	ATTR_LUCK = 65,
	ATTR_CRAFTMAGIC = 66,
	ATTR_CRAFTMELEE = 67,
	ATTR_CRAFTDISTANCE = 68,
	ATTR_CRAFTHEALTH = 69,
	ATTR_CRAFTMANA = 70,
	ATTR_CELUGG = 71,
	ATTR_AUTOOPEN = 72,
	ATTR_GUARDIAN = 73,
	ATTR_BOUNCE = 74,
	TTR_BOUNCECOUNT = 75,
	ATTR_OWNERID = 76,
	ATTR_RESTOREEXP = 77,
	ATTR_ATTRIBUTE_MAP = 128
};

enum Attr_ReadValue
{
	ATTR_READ_CONTINUE,
	ATTR_READ_ERROR,
	ATTR_READ_END
};

// from iomap.h
#pragma pack(1)
struct TeleportDest
{
	uint16_t _x, _y;
	uint8_t _z;
};
#pragma pack()

typedef std::list<Item*> ItemList;
typedef std::vector<Item*> ItemVector;

class Item : virtual public Thing, public ItemAttributes
{
	public:
		static Items items;

		//Factory member to create item of right type based on type
		static Item* CreateItem(const uint16_t type, uint16_t amount = 0);
		static Item* CreateItem(PropStream& propStream);

		static bool loadItem(xmlNodePtr node, Container* parent);
		static bool loadContainer(xmlNodePtr node, Container* parent);
		void setParent(Cylinder* cylinder) override;

		// Constructor for items
		Item(const uint16_t type, uint16_t amount = 0);
		Item(const Item &i): Thing(), ItemAttributes(i), id(i.id), count(i.count) {}
		virtual ~Item() {}

		virtual Item* clone() const;
		virtual void copyAttributes(Item* item);
		void makeUnique(Item* parent);

		virtual Item* getItem() {return this;}
		virtual const Item* getItem() const {return this;}

		virtual Container* getContainer() {return NULL;}
		virtual const Container* getContainer() const {return NULL;}

		virtual Teleport* getTeleport() {return NULL;}
		virtual const Teleport* getTeleport() const {return NULL;}

		virtual TrashHolder* getTrashHolder() {return NULL;}
		virtual const TrashHolder* getTrashHolder() const {return NULL;}

		virtual Mailbox* getMailbox() {return NULL;}
		virtual const Mailbox* getMailbox() const {return NULL;}

		virtual Door* getDoor() {return NULL;}
		virtual const Door* getDoor() const {return NULL;}

		virtual MagicField* getMagicField() {return NULL;}
		virtual const MagicField* getMagicField() const {return NULL;}

		virtual BedItem* getBed() {return NULL;}
		virtual const BedItem* getBed() const {return NULL;}

		uint16_t getID() const {return id;}
		void setID(uint16_t newid);
		uint16_t getClientID() const {return items[id].clientId;}

		static std::string getDescription(const ItemType& it, int32_t lookDistance, const Item* item = NULL, int32_t subType = -1, bool addArticle = true, Player* actor = NULL);
		static std::string getNameDescription(const ItemType& it, const Item* item = NULL, int32_t subType = -1, bool addArticle = true);
		static std::string getWeightDescription(double weight, bool stackable, uint32_t count = 1);
		void generateSerial();
		void getItemAttribute(TooltipDataContainer& tooltipData, ItemTooltipAttributes_t id, const std::string& attribute);
		static void getTooltipData(Item* item, bool useServerId, uint16_t spriteId, uint16_t count, TooltipDataContainer& tooltipData);
		static void getTooltipCombats(const ItemType& it, uint32_t combatId, TooltipDataContainer& tooltipData);
		static void getTooltipStats(const ItemType& it, TooltipDataContainer& tooltipData);
		static void getTooltipSkills(const ItemType& it, TooltipDataContainer& tooltipData);
		static void getTooltipOther(const ItemType& it, TooltipDataContainer& tooltipData);

		virtual std::string getDescription(int32_t lookDistance, Player* actor = NULL) const {return getDescription(items[id], lookDistance, this, -1, true, actor);}
		std::string getNameDescription() const {return getNameDescription(items[id], this);}
		std::string getWeightDescription() const {return getWeightDescription(getWeight(), items[id].stackable && items[id].showCount, count);}

		Player* getHoldingPlayer();
		const Player* getHoldingPlayer() const;

		//serialization
		virtual Attr_ReadValue readAttr(AttrTypes_t attr, PropStream& propStream, bool isMap = false);
		virtual bool unserializeAttr(PropStream& propStream, bool isMap = false);
		virtual bool serializeAttr(PropWriteStream& propWriteStream) const;
		virtual bool unserializeItemNode(FileLoader&, NODE, PropStream& propStream) {return unserializeAttr(propStream, true);}
		void setAutoOpen(int32_t value)
		{
			setAttribute("autoopen", value);
		}
		void resetAutoOpen()
		{
			eraseAttribute("autoopen");
		}
		int32_t getAutoOpen()const;

		// Item attributes
		void setDuration(int32_t time) {setAttribute("duration", time);}
		int32_t getDuration() const;

		ItemDecayType_t getDecayType()
		{
			return items[id].decayType;
		}
	uint32_t getDurationLeft() const {
			if (!attributes) {
				return 0;
			}
			bool ok;
			if (hasInteger64Attribute("decay_timestamp")) {
				int64_t decay_timestamp = getInt64Attr("decay_timestamp",ok) ;
			
					if (decay_timestamp > OTSYS_TIME()){
						return getInt64Attr("decay_timestamp",ok) - OTSYS_TIME();
					}
				else {
					return 0;
				}
			} else {
				bool okz;
				int32_t v = getIntegerAttribute("duration", okz);
				return static_cast<uint32_t>(v);		
			}
		}
		void setDurationLeft(int32_t duration) {
			if (items[id].decayType == DECAY_TYPE_NORMAL) {
				setAttribute("duration", duration);
			} else {
				setInt64Attr("decay_timestamp", OTSYS_TIME() + duration);
			}
		}


		void setDecayTimestamp(int64_t timestamp) {
			setInt64Attr("decay_timestamp", timestamp);
		}
		int64_t getDecayTimestamp() const {
						if (!attributes) {
				return 0;
			}
			bool ok;
			return getInt64Attr("decay_timestamp",ok);
		}
		void setSpecialDescription(const std::string& description) {setAttribute("description", description);}
		void resetSpecialDescription() {eraseAttribute("description");}
		std::string getSpecialDescription() const;

		void setText(const std::string& text) {setAttribute("text", text);}
		void resetText() {eraseAttribute("text");}
		std::string getText() const;

		void setDate(time_t date) {setAttribute("date", (int32_t)date);}
		void resetDate() {eraseAttribute("date");}
		time_t getDate() const;

		void setWriter(std::string writer) {setAttribute("writer", writer);}
		void resetWriter() {eraseAttribute("writer");}
		std::string getWriter() const;

		void setActionId(int32_t aid, bool callEvent = true);
		void resetActionId(bool callEvent = true);
		int32_t getActionId() const;

		void setUniqueId(int32_t uid);
		int32_t getUniqueId() const;

		void setCharges(uint16_t charges) {setAttribute("charges", charges);}
		void resetCharges() {eraseAttribute("charges");}
		uint16_t getCharges() const;

		void setFluidType(uint16_t fluidType) {setAttribute("fluidtype", fluidType);}
		void resetFluidType() {eraseAttribute("fluidtype");}
		uint16_t getFluidType() const;

		void setOwner(uint32_t owner) {setAttribute("owner", (int32_t)owner);}
		uint32_t getOwner() const;

		void setCorpseOwner(uint32_t corpseOwner) {setAttribute("corpseowner", (int32_t)corpseOwner);}
		uint32_t getCorpseOwner();

		void setDecaying(ItemDecayState_t state) {setAttribute("decaying", (int32_t)state);}
		ItemDecayState_t getDecaying() const;

		std::string getName() const;
		std::string getPluralName() const;
		std::string getArticle() const;
		std::string getSetName() const;

		bool isScriptProtected() const;
		bool isDualWield() const;

		int32_t getAttack() const;
		int32_t getCriticalHitChance() const;
		int32_t getExtraAttack() const;
		int32_t getDefense() const;
		int32_t getExtraDefense() const;
		int32_t getPrice() const;

		int32_t getArmor() const;
		int32_t getOwnerId() const;
		int32_t getRestoreExp() const;
		int32_t getImmune() const;
		int32_t getAttackSpeed() const;
		int32_t getHitChance() const;
		int32_t getShootRange() const;
		int32_t getLifeLeech() const;
		int32_t getManaLeech() const;
		int32_t getCriticalHitDamage() const;
		int32_t getMoreWeaponAttack() const;
		int32_t getDamageIncrease() const;
		int32_t getDamageReduction() const;
		int32_t getHealingRuneIncrease() const;
		int32_t getManaRuneIncrease() const;
		int32_t getDamagePenetration() const;
		int32_t getDodge() const;
		int32_t getRarity() const;
		int32_t getSupg() const;
		int32_t getCelupg() const;
		int32_t getNupg() const;
		int32_t getCraft() const;
		int32_t getCraftSet() const;
		int32_t getWaves() const;
		int32_t getManaCostReduction() const;
		int32_t getLuck() const;
		int32_t getGuardian() const;
		int32_t getBounce() const;
		int32_t getBounceCount() const;
		uint32_t getSetPart() const;

		int32_t getCraftMagicLevel() const;
		int32_t getCraftMelee() const;
		int32_t getCraftDistance() const;
		int32_t getCraftHealthRege() const;
		int32_t getCraftManaRege() const;

		int32_t getArmorBlockPhysical() const;

		Ammo_t getAmmoType() const {return items[id].ammoType;}
		WeaponType_t getWeaponType() const {return items[id].weaponType;}
		int32_t getSlotPosition() const {return items[id].slotPosition;}
		int32_t getWieldPosition() const {return items[id].wieldPosition;}

		virtual double getWeight() const;
		void getLight(LightInfo& lightInfo);

		int32_t getMaxWriteLength() const {return items[id].maxTextLength;}
		int32_t getWorth() const {return count * items[id].worth;}
		virtual int32_t getThrowRange() const {return (isPickupable() ? 15 : 2);}

		bool floorChange(FloorChange_t change = CHANGE_NONE) const;
		bool forceSerialize() const {return items[id].forceSerialize || canWriteText() || isContainer() || isBed() || isDoor();}

		bool hasProperty(enum ITEMPROPERTY prop) const;
		bool hasSubType() const {return items[id].hasSubType();}
		bool hasCharges() const {return hasIntegerAttribute("charges");}

		bool canDecay();
		virtual bool canRemove() const {return true;}
		virtual bool canTransform() const {return true;}
		bool canWriteText() const {return items[id].canWriteText;}

		virtual bool isPushable() const {return isMovable();}
		virtual bool isBlocking(const Creature*) const {return items[id].blockSolid;}
		bool isGroundTile() const {return items[id].isGroundTile();}
		bool isContainer() const {return items[id].isContainer();}
		bool isSplash() const {return items[id].isSplash();}
		bool isFluidContainer() const {return (items[id].isFluidContainer());}
		bool isDoor() const {return items[id].isDoor();}
		bool isMagicField() const {return items[id].isMagicField();}
		bool isTeleport() const {return items[id].isTeleport();}
		bool isKey() const {return items[id].isKey();}
		bool isDepot() const {return items[id].isDepot();}
		bool isMailbox() const {return items[id].isMailbox();}
		bool isTrashHolder() const {return items[id].isTrashHolder();}
		bool isBed() const {return items[id].isBed();}
		bool isRune() const {return items[id].isRune();}
		bool isStackable() const {return items[id].stackable;}
		bool isAlwaysOnTop() const {return items[id].alwaysOnTop;}
		bool isMovable() const {return items[id].movable;}
		bool isPickupable() const {return items[id].pickupable;}
		bool isUsable() const {return items[id].usable;}
		bool isHangable() const {return items[id].isHangable;}
		bool isRoteable() const {const ItemType& it = items[id]; return it.rotable && it.rotateTo != 0;}
		bool isWeapon() const {return (items[id].weaponType != WEAPON_NONE);}
		bool isReadable() const {return items[id].canReadText;}
		bool isWare() const {return items[id].wareId != 0;}
		bool isPremiumScroll() const {return items[id].premiumDays > 0;}
		bool isCharm() const {return items[id].isCharm != 0;}

		bool isLoadedFromMap() const {return loadedFromMap;}
		void setLoadedFromMap(bool value) {loadedFromMap = value;}

		CombatType_t getElementType() const {return items[id].hasAbilities() ? items[id].abilities->elementType : COMBAT_NONE;}
		int32_t getElementDamage() const {return items[id].hasAbilities() ? items[id].abilities->elementDamage : 0;}
        int32_t getmaxhealthpoints() const {return items[id].hasAbilities() ? items[id].abilities->statsPercent[STAT_MAXHEALTH] : 0;}
        int32_t getmaxmanapoints() const {return items[id].hasAbilities() ? items[id].abilities->statsPercent[STAT_MAXMANA] : 0;} 
        int32_t itemcharmagiclevel() const {return items[id].hasAbilities() ? items[id].abilities->stats[STAT_MAGICLEVEL] : 0;}  
        int32_t itemcharhpreg() const {return items[id].hasAbilities() ? items[id].abilities->healthGain : 0;}
        int32_t itemcharmanareg() const {return items[id].hasAbilities() ? items[id].abilities->manaGain : 0;}                                                   

		uint16_t getItemCount() const {return count;}
		void setItemCount(uint16_t n) {count = std::max((uint16_t)1, n);}

		uint16_t getSubType() const;
		void setSubType(uint16_t n);

		uint32_t getDefaultDuration() const {return items[id].decayTime * 1000;}
		void setDefaultDuration()
		{
			uint32_t duration = getDefaultDuration();
			if(duration)
				setDuration(duration);
		}

		void setDefaultSubtype();

		Raid* getRaid() {return raid;}
		void setRaid(Raid* _raid) {raid = _raid;}

		virtual void __startDecaying();
		virtual void stopDecaying();
		virtual void onRemoved();
		virtual bool onTradeEvent(TradeEvents_t, Player*, Player*) {return true;}

		static uint32_t countByType(const Item* item, int32_t checkType);

	protected:
		uint16_t id;
		uint16_t count;
		int32_t itemUid;
		int32_t duration;
		Raid* raid;
		bool loadedFromMap;
};

inline std::string Item::getName() const
{
	bool ok;
	std::string v = getStringAttribute("name", ok);
	if(ok)
		return v;

	return items[id].name;
}

inline std::string Item::getPluralName() const
{
	bool ok;
	std::string v = getStringAttribute("pluralname", ok);
	if(ok)
		return v;

	return items[id].pluralName;
}

inline std::string Item::getArticle() const
{
	bool ok;
	std::string v = getStringAttribute("article", ok);
	if(ok)
		return v;

	return items[id].article;
}

inline bool Item::isScriptProtected() const
{
	bool ok;
	bool v = getBooleanAttribute("scriptprotected", ok);
	if(ok)
		return v;

	return false;
}

inline int32_t Item::getCriticalHitChance() const
{
	bool ok;
	int32_t v = getIntegerAttribute("criticalhitchance", ok);
	if(ok)
		return v;

	return items[id].criticalHitChance;
}

inline int32_t Item::getCriticalHitDamage() const
{
	bool ok;
	int32_t v = getIntegerAttribute("criticalhitdamage", ok);
	if(ok)
		return v;

	return items[id].criticalhitdamage;
}

inline int32_t Item::getDamageIncrease() const
{
	bool ok;
	int32_t v = getIntegerAttribute("damageincrease", ok);
	if(ok)
		return v;

	return items[id].damageincrease;
}

inline int32_t Item::getMoreWeaponAttack() const
{
	bool ok;
	int32_t v = getIntegerAttribute("moreweaponattack", ok);
	if(ok)
		return v;

	return items[id].moreweaponattack;
}

inline int32_t Item::getDamageReduction() const
{
	bool ok;
	int32_t v = getIntegerAttribute("damagereduction", ok);
	if(ok)
		return v;

	return items[id].damagereduction;
}

inline int32_t Item::getDodge() const
{
	bool ok;
	int32_t v = getIntegerAttribute("dodge", ok);
	if(ok)
		return v;

	return items[id].dodge;
}

inline int32_t Item::getSupg() const
{
	bool ok;
	int32_t v = getIntegerAttribute("supg", ok);
	if(ok)
		return v;

	return items[id].supg;
}

inline int32_t Item::getCelupg() const
{
	bool ok;
	int32_t v = getIntegerAttribute("celupg", ok);
	if(ok)
		return v;

	return items[id].celupg;
}

inline int32_t Item::getNupg() const
{
	bool ok;
	int32_t v = getIntegerAttribute("nupg", ok);
	if(ok)
		return v;

	return items[id].nupg;
}

inline int32_t Item::getRarity() const
{
	bool ok;
	int32_t v = getIntegerAttribute("rarity", ok);
	if(ok)
		return v;

	return items[id].rarity;
}

inline int32_t Item::getAttack() const
{
	bool ok;
	int32_t v = getIntegerAttribute("attack", ok);
	if(ok)
		return v;

	return items[id].attack;
}

inline int32_t Item::getPrice() const
{
	bool ok;
	int32_t v = getIntegerAttribute("price", ok);
	if(ok)
		return v;

	return items[id].price;
}

inline int32_t Item::getExtraAttack() const
{
	bool ok;
	int32_t v = getIntegerAttribute("extraattack", ok);
	if(ok)
		return v;

	return items[id].extraAttack;
}

inline uint32_t Item::getSetPart() const
{
        return items[id].partOfSet;
}

inline int32_t Item::getDefense() const
{
	bool ok;
	int32_t v = getIntegerAttribute("defense", ok);
	if(ok)
		return v;

	return items[id].defense;
}

inline int32_t Item::getExtraDefense() const
{
	bool ok;
	int32_t v = getIntegerAttribute("extradefense", ok);
	if(ok)
		return v;

	return items[id].extraDefense;
}

inline int32_t Item::getArmor() const
{
	bool ok;
	int32_t v = getIntegerAttribute("armor", ok);
	if(ok)
		return v;

	return items[id].armor;
}

inline int32_t Item::getOwnerId() const
{
	bool ok;
	int32_t v = getIntegerAttribute("ownerid", ok);
	if(ok)
		return v;

	return items[id].ownerid;
}

inline int32_t Item::getRestoreExp() const
{
	bool ok;
	int32_t v = getIntegerAttribute("restoreexp", ok);
	if(ok)
		return v;

	return items[id].restoreexp;
}

inline int32_t Item::getLuck() const
{
	bool ok;
	int32_t v = getIntegerAttribute("luck", ok);
	if(ok)
		return v;

	return items[id].luck;
}

inline int32_t Item::getCraftMagicLevel() const
{
	bool ok;
	int32_t v = getIntegerAttribute("craftmagic", ok);
	if(ok)
		return v;

	return items[id].craftmagic;
}

inline int32_t Item::getCraftMelee() const
{
	bool ok;
	int32_t v = getIntegerAttribute("craftmelee", ok);
	if(ok)
		return v;

	return items[id].craftmelee;
}

inline int32_t Item::getCraftDistance() const
{
	bool ok;
	int32_t v = getIntegerAttribute("craftDistance", ok);
	if(ok)
		return v;

	return items[id].craftDistance;
}

inline int32_t Item::getCraftHealthRege() const
{
	bool ok;
	int32_t v = getIntegerAttribute("crafthealth", ok);
	if(ok)
		return v;

	return items[id].crafthealth;
}

inline int32_t Item::getCraftManaRege() const
{
	bool ok;
	int32_t v = getIntegerAttribute("craftmana", ok);
	if(ok)
		return v;

	return items[id].craftmana;
}

inline int32_t Item::getManaCostReduction() const
{
	bool ok;
	int32_t v = getIntegerAttribute("manacostredction", ok);
	if(ok)
		return v;

	return items[id].manacostredction;
}

inline int32_t Item::getWaves() const
{
	bool ok;
	int32_t v = getIntegerAttribute("wave", ok);
	if(ok)
		return v;

	return items[id].wave;
}

inline int32_t Item::getArmorBlockPhysical() const
{
	bool ok;
	int32_t v = getIntegerAttribute("armorblockphysical", ok);
	if(ok)
		return v;

	return items[id].armorblockphysical;
}

inline int32_t Item::getCraft() const
{
	bool ok;
	int32_t v = getIntegerAttribute("craft", ok);
	if(ok)
		return v;

	return items[id].craft;
}

inline int32_t Item::getCraftSet() const
{
	bool ok;
	int32_t v = getIntegerAttribute("craftset", ok);
	if(ok)
		return v;

	return items[id].craftset;
}

inline int32_t Item::getImmune() const
{
	bool ok;
	int32_t v = getIntegerAttribute("immune", ok);
	if(ok)
		return v;

	return items[id].immune;
}

inline int32_t Item::getHealingRuneIncrease() const
{
	bool ok;
	int32_t v = getIntegerAttribute("healingruneincrease", ok);
	if(ok)
		return v;

	return items[id].healingruneincrease;
}

inline int32_t Item::getManaRuneIncrease() const
{
	bool ok;
	int32_t v = getIntegerAttribute("manaruneincrease", ok);
	if(ok)
		return v;

	return items[id].manaruneincrease;
}

inline int32_t Item::getDamagePenetration() const
{
	bool ok;
	int32_t v = getIntegerAttribute("damagepenetration", ok);
	if(ok)
		return v;

	return items[id].damagepenetration;
}

inline int32_t Item::getLifeLeech() const
{
	bool ok;
	int32_t v = getIntegerAttribute("lifeleech", ok);
	if(ok)
		return v;

	return items[id].lifeleech;
}

inline int32_t Item::getManaLeech() const
{
	bool ok;
	int32_t v = getIntegerAttribute("manaleech", ok);
	if(ok)
		return v;

	return items[id].manaleech;
}

inline int32_t Item::getGuardian() const
{
	bool ok;
	int32_t v = getIntegerAttribute("guardian", ok);
	if(ok)
		return v;

	return items[id].guardian;
}

inline int32_t Item::getBounce() const
{
	bool ok;
	int32_t v = getIntegerAttribute("bounce", ok);
	if(ok)
		return v;

	return items[id].bounce;
}

inline int32_t Item::getBounceCount() const
{
	bool ok;
	int32_t v = getIntegerAttribute("bouncecount", ok);
	if(ok)
		return v;

	return items[id].bouncecount;
}

inline int32_t Item::getAttackSpeed() const
{
	bool ok;
	int32_t v = getIntegerAttribute("attackspeed", ok);
	if(ok)
		return v;

	return items[id].attackspeed;
}

inline int32_t Item::getHitChance() const
{
	bool ok;
	int32_t v = getIntegerAttribute("hitChance", ok);
	if(ok)
		return v;

	return items[id].hitChance;
}

inline int32_t Item::getAutoOpen() const
{
	bool ok;
	int32_t v = getIntegerAttribute("autoopen", ok);
	if(ok)
		return v;

	return -1;
}

inline int32_t Item::getShootRange() const
{
	bool ok;
	int32_t v = getIntegerAttribute("shootrange", ok);
	if(ok)
		return v;

	return items[id].shootRange;
}

inline bool Item::isDualWield() const
{
	bool ok;
	bool v = getBooleanAttribute("dualwield", ok);
	if(ok)
		return v;

	return items[id].dualWield;
}

inline int32_t Item::getDuration() const
{
	bool ok;
	int32_t v = getIntegerAttribute("duration", ok);
	if(ok)
		return v;

	return 0;
}

inline std::string Item::getSpecialDescription() const
{
	bool ok;
	std::string v = getStringAttribute("description", ok);
	if(ok)
		return v;

	return "";
}

inline std::string Item::getText() const
{
	bool ok;
	std::string v = getStringAttribute("text", ok);
	if(ok)
		return v;

	return items[id].text;
}

inline time_t Item::getDate() const
{
	bool ok;
	int32_t v = getIntegerAttribute("date", ok);
	if(ok)
		return (time_t)v;

	return items[id].date;
}

inline std::string Item::getWriter() const
{
	bool ok;
	std::string v = getStringAttribute("writer", ok);
	if(ok)
		return v;

	return items[id].writer;
}

inline int32_t Item::getActionId() const
{
	bool ok;
	int32_t v = getIntegerAttribute("aid", ok);
	if(ok)
		return v;

	return 0;
}

inline int32_t Item::getUniqueId() const
{
	bool ok;
	int32_t v = getIntegerAttribute("uid", ok);
	if(ok)
		return v;

	return 0;
}

inline uint16_t Item::getCharges() const
{
	bool ok;
	int32_t v = getIntegerAttribute("charges", ok);
	if(ok && v >= 0)
		return (uint16_t)v;

	return 0;
}

inline uint16_t Item::getFluidType() const
{
	bool ok;
	int32_t v = getIntegerAttribute("fluidtype", ok);
	if(ok && v >= 0)
		return (uint16_t)v;

	return 0;
}

inline uint32_t Item::getOwner() const
{
	bool ok;
	int32_t v = getIntegerAttribute("owner", ok);
	if(ok)
		return (uint32_t)v;

	return 0;
}

inline uint32_t Item::getCorpseOwner()
{
	bool ok;
	int32_t v = getIntegerAttribute("corpseowner", ok);
	if(ok)
		return (uint32_t)v;

	return 0;
}

inline ItemDecayState_t Item::getDecaying() const
{
	bool ok;
	int32_t v = getIntegerAttribute("decaying", ok);
	if(ok)
		return (ItemDecayState_t)v;

	return DECAYING_FALSE;
}

inline uint32_t Item::countByType(const Item* item, int32_t checkType)
{
	if(checkType != -1 && checkType != (int32_t)item->getSubType())
		return 0;

	return item->getItemCount();
}
#endif
