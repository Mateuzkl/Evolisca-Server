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
#include "otpch.h"
#include <iostream>
#include <iomanip>

#include "item.h"
#include "container.h"
#include "depot.h"

#include "teleport.h"
#include "trashholder.h"
#include "mailbox.h"

#include "luascript.h"
#include "combat.h"

#include "house.h"
#include "beds.h"

#include "actions.h"
#include "configmanager.h"
#include "game.h"
#include "movement.h"
#include "attributesmod.h"

extern Game g_game;
extern ConfigManager g_config;
extern MoveEvents* g_moveEvents;

extern const char* SKILL[];
extern const char* STATS[];
extern const char* STAT_PERCENT[];

extern const char* MANA_REGEN_GAIN;
extern const char* MANA_REGEN_TICK;
extern const char* HEALTH_REGEN_GAIN;
extern const char* HEALTH_REGEN_TICK;

Items Item::items;

Item* Item::CreateItem(const uint16_t type, uint16_t amount/* = 0*/)
{
	const ItemType& it = Item::items[type];
	if(it.group == ITEM_GROUP_DEPRECATED)
	{
		#ifdef __DEBUG__
		std::clog << "[Error - Item::CreateItem] Item " << it.id << " has been declared as deprecated" << std::endl;
		#endif
		return NULL;
	}

	if(!it.id)
		return NULL;

	Item* newItem = NULL;
	if(it.isDepot() || it.id == 21584) {
		newItem = new Depot(type);
	} else if(it.isContainer())
		newItem = new Container(type);
	else if(it.isTeleport())
		newItem = new Teleport(type);
	else if(it.isMagicField())
		newItem = new MagicField(type);
	else if(it.isDoor())
		newItem = new Door(type);
	else if(it.isTrashHolder())
		newItem = new TrashHolder(type, it.magicEffect);
	else if(it.isMailbox())
		newItem = new Mailbox(type);
	else if(it.isBed())
		newItem = new BedItem(type);
	else if(it.id >= 2210 && it.id <= 2212)
		newItem = new Item(type - 3, amount);
	else if(it.id == 2215 || it.id == 2216)
		newItem = new Item(type - 2, amount);
	else if(it.id >= 2202 && it.id <= 2206)
		newItem = new Item(type - 37, amount);
	else if(it.id == 2640)
		newItem = new Item(6132, amount);
	else if(it.id == 6301)
		newItem = new Item(6300, amount);
	else if(it.id == g_config.getNumber(ConfigManager::CHARM_CONTAINER_ID))
		newItem = new Container(type);
	else
		newItem = new Item(type, amount);

	newItem->addRef();
	return newItem;
}

Item* Item::CreateItem(PropStream& propStream)
{
	uint16_t type;
	if(!propStream.getShort(type))
		return NULL;

	return Item::CreateItem(items.getRandomizedItem(type), 0);
}

bool Item::loadItem(xmlNodePtr node, Container* parent)
{
	if(!xmlStrcmp(node->name, (const xmlChar*)"item"))
		return false;

	int32_t intValue;
	std::string strValue;

	Item* item = NULL;
	if(readXMLInteger(node, "id", intValue))
		item = Item::CreateItem(intValue);

	if(!item)
		return false;

	if(readXMLString(node, "attributes", strValue))
	{
		StringVec v, attr = explodeString(strValue, ";");
		for(StringVec::iterator it = attr.begin(); it != attr.end(); ++it)
		{
			v = explodeString((*it), ",");
			if(v.size() < 2)
				continue;

			if(atoi(v[1].c_str()) || v[1] == "0")
				item->setAttribute(v[0].c_str(), atoi(v[1].c_str()));
			else
				item->setAttribute(v[0].c_str(), v[1]);
		}
	}

	//compatibility
	if(readXMLInteger(node, "subtype", intValue) || readXMLInteger(node, "subType", intValue))
		item->setSubType(intValue);

	if(readXMLInteger(node, "actionId", intValue) || readXMLInteger(node, "actionid", intValue)
		|| readXMLInteger(node, "aid", intValue))
		item->setActionId(intValue);

	if(readXMLInteger(node, "uniqueId", intValue) || readXMLInteger(node, "uniqueid", intValue)
		|| readXMLInteger(node, "uid", intValue))
		item->setUniqueId(intValue);

	if(readXMLString(node, "text", strValue))
		item->setText(strValue);

	if(item->getContainer())
		loadContainer(node, item->getContainer());

	if(parent)
		parent->addItem(item);

	return true;
}

bool Item::loadContainer(xmlNodePtr parentNode, Container* parent)
{
	for(xmlNodePtr node = parentNode->children; node; node = node->next)
	{
		if(node->type != XML_ELEMENT_NODE)
			continue;

		if(!xmlStrcmp(node->name, (const xmlChar*)"item") && !loadItem(node, parent))
			return false;
	}

	return true;
}

Item::Item(const uint16_t type, uint16_t amount/* = 0*/):
	ItemAttributes(), id(type)
{
	duration = 0;
	raid = NULL;
	loadedFromMap = false;

	setItemCount(1);
	setDefaultDuration();
	itemUid = -1;

	const ItemType& it = items[type];
	if(it.isFluidContainer() || it.isSplash())
		setFluidType(amount);
	else if(it.stackable)
	{
		if(amount)
			setItemCount(amount);
		else if(it.charges)
			setItemCount(it.charges);
	}
	else if(it.charges)
		setCharges(amount ? amount : it.charges);

	if(it.armorRndMin > 0 && it.armorRndMax > it.armorRndMin)
		setAttribute("armor", it.armorRndMin + rand() % (it.armorRndMax+1 - it.armorRndMin));

	if(it.defenseRndMin > 0 && it.defenseRndMax > it.defenseRndMin)
		setAttribute("defense", it.defenseRndMin + rand() % (it.defenseRndMax+1 - it.defenseRndMin));

	if(it.extraDefenseRndMin > 0 && it.extraDefenseRndMax > it.extraDefenseRndMin)
	if(it.extraDefenseChance == 0 || (it.extraDefenseChance >= rand() % 101) )
		setAttribute("extradefense", it.extraDefenseRndMin + rand() % (it.extraDefenseRndMax+1 - it.extraDefenseRndMin));

	if(it.attackRndMin > 0 && it.attackRndMax > it.attackRndMin)
		setAttribute("attack", it.attackRndMin + rand() % (it.attackRndMax - it.attackRndMin));

	if(it.extraAttackRndMin > 0 && it.extraAttackRndMax > it.extraAttackRndMin)
	if(it.extraAttackChance == 0 || (it.extraAttackChance >= rand() % 101) )
		setAttribute("extraattack", it.extraAttackRndMin + rand() % (it.extraAttackRndMax+1 - it.extraAttackRndMin));

	if(it.attackspeedRndMin > 0 && it.attackspeedRndMax > it.attackspeedRndMin)
	if(it.attackspeedChance == 0 || (it.attackspeedChance >= rand() % 101) )
		setAttribute("attackspeed", it.attackspeedRndMin + rand() % (it.attackspeedRndMax+1 - it.attackspeedRndMin));
}

Item* Item::clone() const
{
	Item* tmp = Item::CreateItem(id, count);
	if(!tmp)
		return NULL;

	if(!attributes || attributes->empty())
		return tmp;

	if (tmp->getDurationLeft() > 0) {
						g_game.startDecay(tmp);
				}

	tmp->createAttributes();
	*tmp->attributes = *attributes;
	tmp->eraseAttribute("uid");
	return tmp;
}

void Item::copyAttributes(Item* item)
{
	if (item && item->attributes && !item->attributes->empty())
	{
		createAttributes();
		*attributes = *item->attributes;
		eraseAttribute("uid");
	}

	g_game.stopDecay(this);
	eraseAttribute("duration");
	eraseAttribute("decay_timestamp");
	}
			void Item::setParent(Cylinder* cylinder) {
					Thing::setParent(cylinder);
				if (getParent() == nullptr) {
					g_game.stopDecay(this); // Assuming g_game is accessible here
				}
}

void Item::makeUnique(Item* parent)
{
	if(!parent || !parent->getUniqueId())
		return;

	ScriptEnviroment::removeUniqueThing(parent);
	setUniqueId(parent->getUniqueId());
	parent->eraseAttribute("uid");
}

void Item::onRemoved()
{
	if(raid)
	{
		raid->unRef();
		raid = NULL;
	}

	ScriptEnviroment::removeTempItem(this);
	if(getUniqueId())
		ScriptEnviroment::removeUniqueThing(this);
}

void Item::setDefaultSubtype()
{
	setItemCount(1);
	const ItemType& it = items[id];
	if(it.charges)
		setCharges(it.charges);
}

void Item::setID(uint16_t newId)
			{
				const ItemType& it = Item::items[newId];
				const ItemType& pit = Item::items[id];
				id = newId;

				uint32_t newDuration = it.decayTime * 1000;
				if (!newDuration && !it.stopTime && it.decayTo == -1)
				{
					g_game.stopDecay(this);
					eraseAttribute("duration");
					eraseAttribute("decay_timestamp");
				}

				eraseAttribute("corpseowner");
				if (it.decayType == DECAY_TYPE_NORMAL) {
					if (newDuration > 0 && (!pit.stopTime || !hasIntegerAttribute("duration")))
					{
						g_game.stopDecay(this);
						setDuration(newDuration);
					} else if (!canDecay()) {
						g_game.stopDecay(this);
					}
				}
			}

bool Item::floorChange(FloorChange_t change/* = CHANGE_NONE*/) const
			{
				if(change < CHANGE_NONE)
					return Item::items[id].floorChange[change];

				for(int32_t i = CHANGE_PRE_FIRST; i < CHANGE_LAST; ++i)
				{
					if(Item::items[id].floorChange[i])
						return true;
				}

				return false;
			}

Player* Item::getHoldingPlayer()
{
	for(Cylinder* p = getParent(); p; p = p->getParent())
	{
		if(p->getCreature())
			return p->getCreature()->getPlayer();
	}

	return NULL;
}

const Player* Item::getHoldingPlayer() const
{
	return const_cast<Item*>(this)->getHoldingPlayer();
}

uint16_t Item::getSubType() const
{
	const ItemType& it = items[id];
	if(it.isFluidContainer() || it.isSplash())
		return getFluidType();

	if(it.charges)
		return getCharges();

	return count;
}

void Item::setSubType(uint16_t n)
{
	const ItemType& it = items[id];
	if(it.isFluidContainer() || it.isSplash())
		setFluidType(n);
	else if(it.charges)
		setCharges(n);
	else
		count = n;
}

Attr_ReadValue Item::readAttr(AttrTypes_t attr, PropStream& propStream, bool isMap)
{
	switch(attr)
	{
		case ATTR_COUNT:
		{
			if (isMap) { //u8
				uint8_t countMapItem;
				propStream.getByte(countMapItem);
				setSubType((uint16_t)countMapItem);
			} else { //u16
				uint16_t countStackItem;
				propStream.getShort(countStackItem);
				setSubType((uint16_t)countStackItem);				
			}
			break;
		}

		case ATTR_ACTION_ID:
		{
			uint16_t aid;
			if(!propStream.getShort(aid))
				return ATTR_READ_ERROR;

			setAttribute("aid", aid);
			break;
		}

		case ATTR_UNIQUE_ID:
		{
			uint16_t uid;
			if(!propStream.getShort(uid))
				return ATTR_READ_ERROR;
			
			itemUid = uid;
			setUniqueId(uid);
			break;
		}

		case ATTR_NAME:
		{
			std::string name;
			if(!propStream.getString(name))
				return ATTR_READ_ERROR;

			setAttribute("name", name);
			break;
		}

		case ATTR_PLURALNAME:
		{
			std::string name;
			if(!propStream.getString(name))
				return ATTR_READ_ERROR;

			setAttribute("pluralname", name);
			break;
		}

		case ATTR_ARTICLE:
		{
			std::string article;
			if(!propStream.getString(article))
				return ATTR_READ_ERROR;

			setAttribute("article", article);
			break;
		}

		case ATTR_CRITICALHITCHANCE:
		{
			int32_t criticalHitChance;
			if(!propStream.getLong((uint32_t&)criticalHitChance))
				return ATTR_READ_ERROR;

			setAttribute("criticalhitchance", criticalHitChance);
			break;
		}

        case ATTR_CRITICALHITDAMAGE:
		{
			int32_t criticalhitdamage;
			if(!propStream.getLong((uint32_t&)criticalhitdamage))
				return ATTR_READ_ERROR;

			setAttribute("criticalhitdamage", criticalhitdamage);
			break;
		}

		case ATTR_MOREWEAPONATTACK:
		{
			int32_t moreweaponattack;
			if(!propStream.getLong((uint32_t&)moreweaponattack))
				return ATTR_READ_ERROR;

			setAttribute("moreweaponattack", moreweaponattack);
			break;
		}

		case ATTR_DAMAGEINCREASE:
		{
			int32_t damageincrease;
			if(!propStream.getLong((uint32_t&)damageincrease))
				return ATTR_READ_ERROR;

			setAttribute("damageincrease", damageincrease);
			break;
		}

		case ATTR_DAMAGEREDUCTION:
		{
			int32_t damagereduction;
			if(!propStream.getLong((uint32_t&)damagereduction))
				return ATTR_READ_ERROR;

			setAttribute("damagereduction", damagereduction);
			break;
		}

		case ATTR_HEALINGRUNEINCREASE:
		{
			int32_t healingruneincrease;
			if(!propStream.getLong((uint32_t&)healingruneincrease))
				return ATTR_READ_ERROR;

			setAttribute("healingruneincrease", healingruneincrease);
			break;
		}

	case ATTR_MANARUNEINCREASE:
		{
			int32_t manaruneincrease;
			if(!propStream.getLong((uint32_t&)manaruneincrease))
				return ATTR_READ_ERROR;

			setAttribute("manaruneincrease", manaruneincrease);
			break;
		}

		case ATTR_DODGE:
		{
			int32_t dodge;
			if(!propStream.getLong((uint32_t&)dodge))
				return ATTR_READ_ERROR;

			setAttribute("dodge", dodge);
			break;
		}

		case ATTR_DAMAGEPENETRATION:
		{
			int32_t damagepenetration;
			if(!propStream.getLong((uint32_t&)damagepenetration))
				return ATTR_READ_ERROR;

			setAttribute("damagepenetration", damagepenetration);
			break;
		}

        case ATTR_LIFELEECH:
		{
			int32_t lifeleech;
			if(!propStream.getLong((uint32_t&)lifeleech))
				return ATTR_READ_ERROR;

			setAttribute("lifeleech", lifeleech);
			break;
		}

		case ATTR_MANALEECH:
		{
			int32_t manaleech;
			if(!propStream.getLong((uint32_t&)manaleech))
				return ATTR_READ_ERROR;

			setAttribute("manaleech", manaleech);
			break;
		}

		case ATTR_SUPG:
		{
			int32_t supg;
			if(!propStream.getLong((uint32_t&)supg))
				return ATTR_READ_ERROR;

			setAttribute("supg", supg);
			break;
		}

	case ATTR_CELUGG:
		{
			int32_t celupg;
			if(!propStream.getLong((uint32_t&)celupg))
				return ATTR_READ_ERROR;

			setAttribute("celupg", celupg);
			break;
		}

	    case ATTR_NUPG:
		{
			int32_t nupg;
			if(!propStream.getLong((uint32_t&)nupg))
				return ATTR_READ_ERROR;

			setAttribute("nupg", nupg);
			break;
		}

        case ATTR_RARITY:
		{
			int32_t rarity;
			if(!propStream.getLong((uint32_t&)rarity))
				return ATTR_READ_ERROR;

			setAttribute("rarity", rarity);
			break;
		}

		case ATTR_ATTACK:
		{
			int32_t attack;
			if(!propStream.getLong((uint32_t&)attack))
				return ATTR_READ_ERROR;

			setAttribute("attack", attack);
			break;
		}

		case ATTR_EXTRAATTACK:
		{
			int32_t attack;
			if(!propStream.getLong((uint32_t&)attack))
				return ATTR_READ_ERROR;

			setAttribute("extraattack", attack);
			break;
		}

		case ATTR_DEFENSE:
		{
			int32_t defense;
			if(!propStream.getLong((uint32_t&)defense))
				return ATTR_READ_ERROR;

			setAttribute("defense", defense);
			break;
		}

		case ATTR_EXTRADEFENSE:
		{
			int32_t defense;
			if(!propStream.getLong((uint32_t&)defense))
				return ATTR_READ_ERROR;

			setAttribute("extradefense", defense);
			break;
		}

		case ATTR_ARMOR:
		{
			int32_t armor;
			if(!propStream.getLong((uint32_t&)armor))
				return ATTR_READ_ERROR;

			setAttribute("armor", armor);
			break;
		}

		case ATTR_OWNERID:
		{
			int32_t ownerid;
			if(!propStream.getLong((uint32_t&)ownerid))
				return ATTR_READ_ERROR;

			setAttribute("ownerid", ownerid);
			break;
		}

		case ATTR_RESTOREEXP:
		{
			int32_t restoreexp;
			if(!propStream.getLong((uint32_t&)restoreexp))
				return ATTR_READ_ERROR;

			setAttribute("restoreexp", restoreexp);
			break;
		}

		case ATTR_GUARDIAN:
		{
			int32_t guardian;
			if(!propStream.getLong((uint32_t&)guardian))
				return ATTR_READ_ERROR;

			setAttribute("guardian", guardian);
			break;
		}

		case ATTR_BOUNCE:
		{
			int32_t bounce;
			if(!propStream.getLong((uint32_t&)bounce))
				return ATTR_READ_ERROR;

			setAttribute("bounce", bounce);
			break;
		}

		case TTR_BOUNCECOUNT:
		{
			int32_t bouncecount;
			if(!propStream.getLong((uint32_t&)bouncecount))
				return ATTR_READ_ERROR;

			setAttribute("bouncecount", bouncecount);
			break;
		}

		case ATTR_AUTOOPEN:
		{
			int32_t autoopen;
			if (!propStream.getLong((uint32_t&)autoopen))
				return ATTR_READ_ERROR;

			setAttribute("autoopen", autoopen);
			break;
		}

	case ATTR_ARMORBLOCKPHYSICAL:
		{
			int32_t armorblockphysical;
			if(!propStream.getLong((uint32_t&)armorblockphysical))
				return ATTR_READ_ERROR;

			setAttribute("armorblockphysical", armorblockphysical);
			break;
		}


	case ATTR_WAVES:
		{
			int32_t wave;
			if(!propStream.getLong((uint32_t&)wave))
				return ATTR_READ_ERROR;

			setAttribute("wave", wave);
			break;
		}

	case ATTR_CRAFT:
		{
			int32_t craft;
			if(!propStream.getLong((uint32_t&)craft))
				return ATTR_READ_ERROR;

			setAttribute("craft", craft);
			break;
		}


	case ATTR_CRAFTSET:
		{
			int32_t craftset;
			if(!propStream.getLong((uint32_t&)craftset))
				return ATTR_READ_ERROR;

			setAttribute("craftset", craftset);
			break;
		}

	case ATTR_CRAFTMAGIC:
		{
			int32_t craftmagic;
			if(!propStream.getLong((uint32_t&)craftmagic))
				return ATTR_READ_ERROR;

			setAttribute("craftmagic", craftmagic);
			break;
		}

	case ATTR_CRAFTMELEE:
		{
			int32_t craftmelee;
			if(!propStream.getLong((uint32_t&)craftmelee))
				return ATTR_READ_ERROR;

			setAttribute("craftmelee", craftmelee);
			break;
		}

	case ATTR_CRAFTDISTANCE:
		{
			int32_t craftDistance;
			if(!propStream.getLong((uint32_t&)craftDistance))
				return ATTR_READ_ERROR;

			setAttribute("craftDistance", craftDistance);
			break;
		}

		case ATTR_CRAFTHEALTH:
		{
			int32_t crafthealth;
			if(!propStream.getLong((uint32_t&)crafthealth))
				return ATTR_READ_ERROR;

			setAttribute("crafthealth", crafthealth);
			break;
		}

	case ATTR_CRAFTMANA:
		{
			int32_t craftmana;
			if(!propStream.getLong((uint32_t&)craftmana))
				return ATTR_READ_ERROR;

			setAttribute("craftmana", craftmana);
			break;
		}

      case ATTR_IMMUNE:
		{
			int32_t immune;
			if(!propStream.getLong((uint32_t&)immune))
				return ATTR_READ_ERROR;

			setAttribute("immune", immune);
			break;
		}

		case ATTR_ATTACKSPEED:
		{
			int32_t attackSpeed;
			if(!propStream.getLong((uint32_t&)attackSpeed))
				return ATTR_READ_ERROR;

			setAttribute("attackspeed", attackSpeed);
			break;
		}

	case ATTR_PRICE:
		{
			int32_t price;
			if(!propStream.getLong((uint32_t&)price))
				return ATTR_READ_ERROR;

			setAttribute("price", price);
			break;
		}

	case ATTR_MANACOSTREDUCTION:
		{
			int32_t manacostredction;
			if(!propStream.getLong((uint32_t&)manacostredction))
				return ATTR_READ_ERROR;

			setAttribute("manacostredction", manacostredction);
			break;
		}

	case ATTR_LUCK:
		{
			int32_t luck;
			if(!propStream.getLong((uint32_t&)luck))
				return ATTR_READ_ERROR;

			setAttribute("luck", luck);
			break;
		}

		case ATTR_HITCHANCE:
		{
			int32_t hitChance;
			if(!propStream.getLong((uint32_t&)hitChance))
				return ATTR_READ_ERROR;

			setAttribute("hitchance", hitChance);
			break;
		}

		case ATTR_SCRIPTPROTECTED:
		{
			uint8_t protection;
			if(!propStream.getByte(protection))
				return ATTR_READ_ERROR;

			setAttribute("scriptprotected", protection != 0);
			break;
		}

		case ATTR_DUALWIELD:
		{
			uint8_t wield;
			if(!propStream.getByte(wield))
				return ATTR_READ_ERROR;

			setAttribute("dualwield", wield != 0);
			break;
		}

		case ATTR_TEXT:
		{
			std::string text;
			if(!propStream.getString(text))
				return ATTR_READ_ERROR;

			setAttribute("text", text);
			break;
		}

		case ATTR_WRITTENDATE:
		{
			int32_t date;
			if(!propStream.getLong((uint32_t&)date))
				return ATTR_READ_ERROR;

			setAttribute("date", date);
			break;
		}

		case ATTR_WRITTENBY:
		{
			std::string writer;
			if(!propStream.getString(writer))
				return ATTR_READ_ERROR;

			setAttribute("writer", writer);
			break;
		}

		case ATTR_DESC:
		{
			std::string text;
			if(!propStream.getString(text))
				return ATTR_READ_ERROR;

			setAttribute("description", text);
			break;
		}

		case ATTR_RUNE_CHARGES:
		{
			uint8_t charges;
			if(!propStream.getByte(charges))
				return ATTR_READ_ERROR;

			setSubType((uint16_t)charges);
			break;
		}

		case ATTR_CHARGES:
		{
			uint16_t charges;
			if(!propStream.getShort(charges))
				return ATTR_READ_ERROR;

			setSubType(charges);
			break;
		}

		case ATTR_DURATION:
		{
			int32_t duration;
			if(!propStream.getLong((uint32_t&)duration))
				return ATTR_READ_ERROR;

			setAttribute("duration", duration);
						this->duration = duration;
						break;
					}

				case ATTR_DECAY_TIMESTAMP: {
		
						int64_t decayTimestamp;
						if(!propStream.GET_UULONG((uint64_t&)decayTimestamp))
							return ATTR_READ_ERROR;

					setInt64Attr("decay_timestamp", decayTimestamp);
					break;
				}

		//these should be handled through derived classes
		//if these are called then something has changed in the items.otb since the map was saved
		//just read the values

		//Depot class
		case ATTR_DEPOT_ID:
		{
			uint16_t depot;
			if(!propStream.getShort(depot))
				return ATTR_READ_ERROR;

			break;
		}

		//Door class
		case ATTR_HOUSEDOORID:
		{
			uint8_t door;
			if(!propStream.getByte(door))
				return ATTR_READ_ERROR;

			break;
		}

		//Teleport class
		case ATTR_TELE_DEST:
		{
			TeleportDest* dest;
			if(!propStream.getStruct(dest))
				return ATTR_READ_ERROR;

			break;
		}

		//Bed class
		case ATTR_SLEEPERGUID:
		{
			uint32_t sleeper;
			if(!propStream.getLong(sleeper))
				return ATTR_READ_ERROR;

			break;
		}

		case ATTR_SLEEPSTART:
		{
			uint32_t sleepStart;
			if(!propStream.getLong(sleepStart))
				return ATTR_READ_ERROR;

			break;
		}

		//Container class
		case ATTR_CONTAINER_ITEMS:
		{
			uint32_t _count;
			propStream.getLong(_count);
			return ATTR_READ_ERROR;
		}

		//ItemAttributes class
		case ATTR_ATTRIBUTE_MAP:
		{
			bool unique = hasIntegerAttribute("uid"), ret = unserializeMap(propStream);
			if(!unique && hasIntegerAttribute("uid")) // unfortunately we have to do this
				ScriptEnviroment::addUniqueThing(this);

			// this attribute has a custom behavior as well
			if(getDecaying() != DECAYING_FALSE)
				setDecaying(DECAYING_PENDING);

			if(ret)
				break;
		}

		default:
			return ATTR_READ_ERROR;
	}

	return ATTR_READ_CONTINUE;
}

bool Item::unserializeAttr(PropStream& propStream, bool isMap)
{
	uint8_t attrType = ATTR_END;
	while(propStream.getByte(attrType) && attrType != ATTR_END)
	{
		switch(readAttr((AttrTypes_t)attrType, propStream, isMap))
		{
			case ATTR_READ_ERROR:
				std::clog<<"failed attribute while loading is"<<attrType<<std::endl;
				return false;

			case ATTR_READ_END:
				return true;

			default:
				break;
		}
	}

	return true;
}

bool Item::serializeAttr(PropWriteStream& propWriteStream) const
{
	if (isStackable() || isFluidContainer() || isSplash())
	{
		propWriteStream.addByte(ATTR_COUNT);
		propWriteStream.addShort((uint16_t)getSubType());
	}
	if (items[id].decayType == DECAY_TYPE_TIMESTAMP && hasInteger64Attribute("decay_timestamp")) {
		propWriteStream.addByte(ATTR_DECAY_TIMESTAMP);
		bool ok;
		propWriteStream.ADD_UULONG(getInt64Attr("decay_timestamp",ok));
	}
	if (duration != 0)
	{
		propWriteStream.addByte(ATTR_DURATION);
		propWriteStream.addType(duration);
	}

	if (attributes && !attributes->empty())
	{
		propWriteStream.addByte(ATTR_ATTRIBUTE_MAP);
		serializeMap(propWriteStream);
	}

	return true;
}

bool Item::hasProperty(enum ITEMPROPERTY prop) const
{
	const ItemType& it = items[id];
	switch(prop)
	{
		case BLOCKSOLID:
			if(it.blockSolid)
				return true;

			break;

		case MOVABLE:
			if(it.movable && (!loadedFromMap || (!getUniqueId()
				&& (!getActionId() || !getContainer()))))
				return true;

			break;

		case HASHEIGHT:
			if(it.hasHeight)
				return true;

			break;

		case BLOCKPROJECTILE:
			if(it.blockProjectile)
				return true;

			break;

		case BLOCKPATH:
			if(it.blockPathFind)
				return true;

			break;

		case ISVERTICAL:
			if(it.isVertical)
				return true;

			break;

		case ISHORIZONTAL:
			if(it.isHorizontal)
				return true;

			break;

		case IMMOVABLEBLOCKSOLID:
			if(it.blockSolid && (!it.movable || (loadedFromMap &&
				(getUniqueId() || (getActionId() && getContainer())))))
				return true;

			break;

		case IMMOVABLEBLOCKPATH:
			if(it.blockPathFind && (!it.movable || (loadedFromMap &&
				(getUniqueId() || (getActionId() && getContainer())))))
				return true;

			break;

		case SUPPORTHANGABLE:
			if(it.isHorizontal || it.isVertical)
				return true;

			break;

		case IMMOVABLENOFIELDBLOCKPATH:
			if(!it.isMagicField() && it.blockPathFind && (!it.movable || (loadedFromMap &&
				(getUniqueId() || (getActionId() && getContainer())))))
				return true;

			break;

		case NOFIELDBLOCKPATH:
			if(!it.isMagicField() && it.blockPathFind)
				return true;

			break;

		case FLOORCHANGEDOWN:
			if(it.floorChange[CHANGE_DOWN])
				return true;

			break;

		case FLOORCHANGEUP:
			for(uint16_t i = CHANGE_FIRST; i <= CHANGE_PRE_LAST; ++i)
			{
				if(it.floorChange[i])
					return true;
			}

			break;

		default:
			break;
	}

	return false;
}

double Item::getWeight() const
{
	if(isStackable())
		return items[id].weight * std::max((int32_t)1, (int32_t)count);

	return items[id].weight;
}

std::string Item::getDescription(const ItemType& it, int32_t lookDistance, const Item* item/* = NULL*/,
	int32_t subType/* = -1*/, bool addArticle/* = true*/, Player* actor /*= NULL*/)
{
	std::ostringstream s;
	s << getNameDescription(it, item, subType, addArticle);
	if(item)
		subType = item->getSubType();
	if(item && item->getImmune())
		{
                        if(const Player* player = item->getHoldingPlayer())
                        {
                                if(player->isInventoryOnCooldown(SLOT_NECKLACE))
                                {
                                        s  << " cooldown: "<< static_cast<int32_t>(player->getInventoryCooldown(SLOT_NECKLACE));
                                                     
                                }    
                              else if(player->isInventoryOnCooldown(SLOT_NECKLACE) < 1 )
	{
                                s << " Active: makes you immune to any damage for 5 seconds"; 
                            }
                        }                                     
                }

	bool dot = true;
	if(it.isRune())
	{
		if(!it.runeSpellName.empty())
			s << "(\"" << it.runeSpellName << "\")";

		if(it.runeLevel > 0 || it.runeMagLevel > 0 || (it.vocationString != "" && it.wieldInfo == 0))
		{
			s << "." << std::endl << "It can only be used";
			if(it.vocationString != "" && it.wieldInfo == 0)
				s << " by " << it.vocationString;

			bool begin = true;
			if(g_config.getBool(ConfigManager::USE_RUNE_REQUIREMENTS) && it.runeLevel > 0)
			{
				begin = false;
				s << " with level " << it.runeLevel;
			}

			if(g_config.getBool(ConfigManager::USE_RUNE_REQUIREMENTS) && it.runeMagLevel > 0)
			{
				begin = false;
				s << " " << (begin ? "with" : "and") << " magic level " << it.runeMagLevel;
			}

			if(g_config.getBool(ConfigManager::USE_RUNE_REQUIREMENTS) && !begin)
				s << " or higher";
		}
	}
	else if(it.weaponType != WEAPON_NONE)
	{
		bool begin = true;
		if(it.weaponType == WEAPON_DIST && it.ammoType != AMMO_NONE)
		{
			begin = false;
			s << " (Range:" << int32_t(item ? item->getShootRange() : it.shootRange);
			if(it.attack || it.extraAttack || (item && (item->getAttack() || item->getExtraAttack())))
			{
				s << ", Atk " << std::showpos << int32_t(item ? item->getAttack() : it.attack);
				if(it.extraAttack || (item && item->getExtraAttack()))
					s << " " << std::showpos << int32_t(item ? item->getExtraAttack() : it.extraAttack) << std::noshowpos;
			}

			if(it.hitChance != -1 || (item && item->getHitChance() != -1))
				s << ", Hit% " << std::showpos << (item ? item->getHitChance() : it.hitChance) << std::noshowpos;

		}
		else if(it.weaponType != WEAPON_AMMO)
		{
			int32_t attack, defense, extraDefense;
			if (item) {
				attack = item->getAttack();
				defense = item->getDefense();
				extraDefense = item->getExtraDefense();
			} else {
				attack = it.attack;
				defense = it.defense;
				extraDefense = it.extraDefense;
			}

			if (attack != 0) {
				begin = false;
				s << " (Atk:" << attack;

				if (it.abilities && it.abilities->elementType != COMBAT_NONE && it.abilities->elementDamage != 0) {
					s << " physical + " << it.abilities->elementDamage << ' ' << getCombatName(it.abilities->elementType);
				}
			}

			if (defense != 0 || extraDefense != 0) {
				if (begin) {
					begin = false;
					s << " (";
				} else {
					s << ", ";
				}

				s << "Def:" << defense;
				if (extraDefense != 0) {
					s << ' ' << std::showpos << extraDefense << std::noshowpos;
				}
			}
		}
		
		if(it.criticalHitChance || (item && item->getCriticalHitChance()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "critical hit chance:" << std::showpos << int32_t(item ? item->getCriticalHitChance() : it.criticalHitChance) << "%"<< std::noshowpos;
		}

		if(it.criticalhitdamage || (item && item->getCriticalHitDamage()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "critical damage: +" << (item ? item->getCriticalHitDamage() : it.criticalhitdamage) << "%"<< std::noshowpos;
		}

		if(it.attackspeed || (item && item->getAttackSpeed()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "attack speed: +" << (item ? item->getAttackSpeed() : it.attackspeed)<< "%"<< std::noshowpos;
		}

		if(it.bounce || item && item->getBounce() > 0)
			{
               if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";
 
           s << "bounce chance: " << (item ? item->getBounce() : it.bounce)<< "%"<< std::noshowpos;
        }


		if(it.bouncecount || item && item->getBounceCount() > 0)
			{
             if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "bounce target: " << (item ? item->getBounceCount() : it.bouncecount)<< ""<< std::noshowpos;
        }

		if(it.damageincrease || (item && item->getDamageIncrease()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "damage increase: +" << (item ? item->getDamageIncrease() : it.damageincrease)<< "%"<< std::noshowpos;
		}

		if(it.damagereduction || (item && item->getDamageReduction()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "damage reduction: +" << (item ? item->getDamageReduction() : it.damagereduction)<< "%"<< std::noshowpos;
		}

		if(it.damagepenetration || (item && item->getDamagePenetration()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "damage penetration: +" << (item ? item->getDamagePenetration() : it.damagepenetration)<< "%"<< std::noshowpos;
		}

		if(it.healingruneincrease || (item && item->getHealingRuneIncrease()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "healing rune increase: +" << (item ? item->getHealingRuneIncrease() : it.healingruneincrease)<< "%"<< std::noshowpos;
		}

	   if(it.manaruneincrease || (item && item->getManaRuneIncrease()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "mana rune increase: +" << (item ? item->getManaRuneIncrease() : it.manaruneincrease)<< "%"<< std::noshowpos;
		}

		if(it.lifeleech || (item && item->getLifeLeech()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "life leech amount: +" << std::fixed << std::setprecision(1) << (item ? item->getLifeLeech()/ 30.0 : it.lifeleech )<< "%"<< std::noshowpos;
		
		}

		if(it.manaleech || (item && item->getManaLeech()))
		{		
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";
			s << "mana leech amount: +" << std::fixed << std::setprecision(1) << (item ? item->getManaLeech()/ 30.0 : it.manaleech )<< "%"<< std::noshowpos;

		}

		if(it.moreweaponattack || (item && item->getMoreWeaponAttack()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "extra weapon attack: +" << (item ? item->getMoreWeaponAttack() : it.moreweaponattack)<< ""<< std::noshowpos;
		}

 if(it.manacostredction || (item && item->getManaCostReduction()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "mana cost redction: " << (item ? item->getManaCostReduction() : it.manacostredction)<< "%"<< std::noshowpos;
		}

		if(it.dodge || (item && item->getDodge()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "dodge: +" << (item ? item->getDodge() : it.dodge)<< "%"<< std::noshowpos;
		}
        if(it.luck || (item && item->getLuck()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "luck: " << (item ? item->getLuck() : it.luck)<< "%"<< std::noshowpos;
		}
        if(it.price || (item && item->getPrice()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "price: " << (item ? item->getPrice() : it.price)<< "%"<< std::noshowpos;
		}
	 if(it.hasAbilities())
		{
	    if (item) {
		for(uint16_t i = SKILL_FIRST; i <= SKILL_LAST; ++i)
		{
			// BEGIN ATTRIBUTES MOD
			// Get the value if any from items attribute list
boost::any attr;

attr = item->getAttribute("fist");
attr = item->getAttribute("club");
attr = item->getAttribute("sword");
attr = item->getAttribute("axe");
attr = item->getAttribute("distance");
attr = item->getAttribute("shielding");
attr = item->getAttribute("fishing");

			// Make sure we either have abilities or an attribute
			if(!it.abilities->skills[i] && attr.empty())
				continue;
            int32_t val = 0;
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			// Holds the total increased value
			

			// If we have an ability then include that into the value
			if (it.abilities->skills[i])
				val = (int32_t)it.abilities->skills[i];

			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t))))
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
			}

			s << getSkillName(i) << " " << std::showpos << val << std::noshowpos;
			// END ATTRIBUTES MOD
		}
	}
if (item) {
		// BEGIN ATTRIBUTES MOD
		boost::any attr = item->getAttribute(STATS[STAT_MAGICLEVEL]);

		if(it.abilities->stats[STAT_MAGICLEVEL] || !attr.empty())
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			// Holds the total increased value
			int32_t val = 0;

			// If we have an ability then include that into the value
			if (it.abilities->stats[STAT_MAGICLEVEL])
				val = (int32_t)it.abilities->stats[STAT_MAGICLEVEL];

			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t))))
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
			}

			s << "magic level " << std::showpos << val << std::noshowpos;
		}
	}
if (item) {
	          boost::any attr = item->getAttribute(MANA_REGEN_GAIN);
                if (it.abilities->manaGain || !attr.empty()) 

                {
                    if (begin) 
                    {
                        begin = false;
                        s << " (";
                    } 
                    else
                   s << ", ";

                int32_t val = 0;
                int32_t val1 = 0;

			// If we have an ability then include that into the answer
			if (it.abilities->manaGain)
				val = (int32_t)it.abilities->manaGain;
			
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
}
			// If we have an ability then include that into the answer
			if (it.abilities->manaTicks)
				val1 = (int32_t)it.abilities->manaTicks;
			 boost::any attr = item->getAttribute(MANA_REGEN_TICK);
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val1 += boost::any_cast<int32_t>(attr);
			}
                   // s << "MP " << std::showpos << val << std::noshowpos;
                  s << "MP +"<<val << "/" << val1/1000<< "sec";
                }
        }
if (item) {
	          boost::any attr = item->getAttribute(HEALTH_REGEN_GAIN);
                if (it.abilities->healthGain || !attr.empty())

                 {

                    if (begin) 
                    {
                        begin = false;
                        s << " (";
                    } 
                    else
                        s << ", ";
                    
                  int32_t val = 0;
                int32_t val1 = 0;

			// If we have an ability then include that into the answer
			if (it.abilities->healthGain)
				val = (int32_t)it.abilities->healthGain;
			
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
}
			// If we have an ability then include that into the answer
			if (it.abilities->healthTicks)
				val1 = (int32_t)it.abilities->healthTicks;
			           boost::any attr = item->getAttribute(HEALTH_REGEN_TICK);
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val1 += boost::any_cast<int32_t>(attr);
			}
                  //  s << "HP " << std::showpos << val << std::noshowpos;
                   s << "HP +"<<val <<"/"<<val1/1000<< "sec";
                }
        }
        if (item) {
        boost::any attr2 = item->getAttribute(STAT_PERCENT[STAT_MAXHEALTH]);
            if (it.abilities->statsPercent[STAT_MAXHEALTH] || !attr2.empty())
           
            {
                if (begin)
                {
                    begin = false;
                    s << " (";
                }
                else
                    s << ", ";
                // Holds the total increased value
                int32_t val2 = 0;

                // If we have an ability then include that into the value
                if (it.abilities->statsPercent[STAT_MAXHEALTH])
                    val2 = (int32_t)it.abilities->statsPercent[STAT_MAXHEALTH] -100;
                // Make sure the value exist and that it is either float or integer.
                if (!attr2.empty() && ((attr2.type() == typeid(float)) || (attr2.type() == typeid(int32_t))))
                {
                    // Add attribute value to val
                    val2 += boost::any_cast<int32_t>(attr2);
                }
                s << "max health " << std::showpos << val2 << std::noshowpos<< "%";;
            }
        }
                if (item) {
boost::any attr2 = item->getAttribute(STAT_PERCENT[STAT_MAXMANA]);
            if (it.abilities->statsPercent[STAT_MAXMANA] || !attr2.empty())
           
            {
                if (begin)
                {
                    begin = false;
                    s << " (";
                }
                else
                    s << ", ";
                // Holds the total increased value
                int32_t val2 = 0;

                // If we have an ability then include that into the value
                if (it.abilities->statsPercent[STAT_MAXMANA])
                    val2 = (int32_t)it.abilities->statsPercent[STAT_MAXMANA] -100;
                // Make sure the value exist and that it is either float or integer.
                if (!attr2.empty() && ((attr2.type() == typeid(float)) || (attr2.type() == typeid(int32_t))))
                {
                    // Add attribute value to val
                    val2 += boost::any_cast<int32_t>(attr2);
                }
                s << "max mana " << std::showpos << val2 << std::noshowpos<< "%";;
            }
        }

			int32_t show = it.abilities->absorb[COMBAT_ALL];
			if(!show)
			{
				bool tmp = true;
				for(uint32_t i = (COMBAT_FIRST + 1); i <= COMBAT_LAST; i <<= 1)
				{
					if(!it.abilities->absorb[i])
						continue;

					if(tmp)
					{
						tmp = false;
						if(begin)
						{
							begin = false;
							s << " (";
						}
						else
							s << ", ";

						s << "protection ";
					}
					else
						s << ", ";

					s << getCombatName((CombatType_t)i) << " " << std::showpos << it.abilities->absorb[i] << std::noshowpos << "%";
				}
			}
			else
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "protection all " << std::showpos << show << std::noshowpos << "%";
			}

			show = it.abilities->fieldAbsorb[COMBAT_ALL];
			if(!show)
			{
				bool tmp = true;
				for(uint32_t i = (COMBAT_FIRST + 1); i <= COMBAT_LAST; i <<= 1)
				{
					if(!it.abilities->fieldAbsorb[i])
						continue;

					if(tmp)
					{
						tmp = false;
						if(begin)
						{
							begin = false;
							s << " (";
						}
						else
							s << ", ";

						s << "protection ";
					}
					else
						s << ", ";

					s << getCombatName((CombatType_t)i) << " field " << std::showpos << it.abilities->absorb[i] << std::noshowpos << "%";
				}
			}
			else
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "protection all fields " << std::showpos << show << std::noshowpos << "%";
			}

			show = it.abilities->reflect[REFLECT_CHANCE][COMBAT_ALL];
			if(!show)
			{
				bool tmp = true;
				for(uint32_t i = (COMBAT_FIRST + 1); i <= COMBAT_LAST; i <<= 1)
				{
					if(!it.abilities->reflect[REFLECT_CHANCE][i] || !it.abilities->reflect[REFLECT_PERCENT][i])
						continue;

					if(tmp)
					{
						tmp = false;
						if(begin)
						{
							begin = false;
							s << " (";
						}
						else
							s << ", ";

						s << "reflect: ";
					}
					else
						s << ", ";

					s << it.abilities->reflect[REFLECT_CHANCE][i] << "% for ";
					if(it.abilities->reflect[REFLECT_PERCENT][i] > 99)
						s << "whole";
					else if(it.abilities->reflect[REFLECT_PERCENT][i] >= 75)
						s << "huge";
					else if(it.abilities->reflect[REFLECT_PERCENT][i] >= 50)
						s << "medium";
					else if(it.abilities->reflect[REFLECT_PERCENT][i] >= 25)
						s << "small";
					else
						s << "tiny";

					s << getCombatName((CombatType_t)i);
				}

				if(!tmp)
					s << " damage";
			}
			else
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				int32_t tmp = it.abilities->reflect[REFLECT_PERCENT][COMBAT_ALL];
				s << "reflect: " << show << "% for ";
				if(tmp)
				{
					if(tmp > 99)
						s << "whole";
					else if(tmp >= 75)
						s << "huge";
					else if(tmp >= 50)
						s << "medium";
					else if(tmp >= 25)
						s << "small";
					else
						s << "tiny";
				}
				else
					s << "mixed";

				s << " damage";
			}

			if(it.abilities->speed)
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "speed " << std::showpos << (int32_t)(it.abilities->speed / 2) << std::noshowpos;
			}

			if(it.abilities->invisible)
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "invisibility";
			}

			if(it.abilities->manaShield)
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "mana shield";
			}

			if(hasBitSet(CONDITION_DRUNK, it.abilities->conditionSuppressions))
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "hard drinking";
			}
		}

		if(it.dualWield || (item && item->isDualWield()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "dual wielding";
		}

		if(!begin)
			s << ")";
	}
	else if(it.armor || (item && item->getArmor()) || it.showAttributes)
	{
		int32_t tmp = it.armor;
		if(item)
			tmp = item->getArmor();

		bool begin = true;
		if(tmp)
		{
			s << " (Arm:" << tmp;
			begin = false;
		}

		if(it.criticalHitChance || (item && item->getCriticalHitChance()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "critical hit chance:" << std::showpos << int32_t(item ? item->getCriticalHitChance() : it.criticalHitChance) << "%"<< std::noshowpos;
		}

		if(it.criticalhitdamage || (item && item->getCriticalHitDamage()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "critical damage: +" << (item ? item->getCriticalHitDamage() : it.criticalhitdamage) << "%"<< std::noshowpos;
		}

		if(it.attackspeed || (item && item->getAttackSpeed()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "attack speed: +" << (item ? item->getAttackSpeed() : it.attackspeed)<< "%"<< std::noshowpos;
		}

		if(it.bounce || item && item->getBounce() > 0)
			{
               if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";
 
           s << "bounce chance: " << (item ? item->getBounce() : it.bounce)<< "%"<< std::noshowpos;
        }


		if(it.bouncecount || item && item->getBounceCount() > 0)
			{
             if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "bounce target: " << (item ? item->getBounceCount() : it.bouncecount)<< ""<< std::noshowpos;
        }

		if(it.damageincrease || (item && item->getDamageIncrease()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "damage increase: +" << (item ? item->getDamageIncrease() : it.damageincrease)<< "%"<< std::noshowpos;
		}

		if(it.damagereduction || (item && item->getDamageReduction()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "damage reduction: +" << (item ? item->getDamageReduction() : it.damagereduction)<< "%"<< std::noshowpos;
		}

		if(it.damagepenetration || (item && item->getDamagePenetration()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "damage penetration: +" << (item ? item->getDamagePenetration() : it.damagepenetration)<< "%"<< std::noshowpos;
		}

		if(it.healingruneincrease || (item && item->getHealingRuneIncrease()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "healing rune increase: +" << (item ? item->getHealingRuneIncrease() : it.healingruneincrease)<< "%"<< std::noshowpos;
		}

		if(it.manaruneincrease || (item && item->getManaRuneIncrease()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "mana rune increase: +" << (item ? item->getManaRuneIncrease() : it.manaruneincrease)<< "%"<< std::noshowpos;
		}

		if(it.lifeleech || (item && item->getLifeLeech()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "life leech amount: +" << std::fixed << std::setprecision(1) << (item ? item->getLifeLeech()/ 30.0 : it.lifeleech )<< "%"<< std::noshowpos;
		
		}

		if(it.manaleech || (item && item->getManaLeech()))
		{		
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "mana leech amount: +" << std::fixed << std::setprecision(1) << (item ? item->getManaLeech()/ 30.0 : it.manaleech )<< "%"<< std::noshowpos;

		}

		if(it.moreweaponattack || (item && item->getMoreWeaponAttack()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "extra weapon attack: +" << (item ? item->getMoreWeaponAttack() : it.moreweaponattack)<< ""<< std::noshowpos;
		}

		if(it.manacostredction || (item && item->getManaCostReduction()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "mana cost redction: " << (item ? item->getManaCostReduction() : it.manacostredction)<< "%"<< std::noshowpos;

		}

		if(it.dodge || (item && item->getDodge()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "dodge: +" << (item ? item->getDodge() : it.dodge)<< "%"<< std::noshowpos;
		}
		if(it.luck || (item && item->getLuck()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "luck: " << (item ? item->getLuck() : it.luck)<< "%"<< std::noshowpos;
		}

        if(it.price || (item && item->getPrice()))
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			s << "price: " << (item ? item->getPrice() : it.price)<< "%"<< std::noshowpos;
		}

		if(it.hasAbilities())
		{
			if (item) {
		for(uint16_t i = SKILL_FIRST; i <= SKILL_LAST; ++i)
		{
			// BEGIN ATTRIBUTES MOD
			// Get the value if any from items attribute list
			boost::any attr;

attr = item->getAttribute("fist");
attr = item->getAttribute("club");
attr = item->getAttribute("sword");
attr = item->getAttribute("axe");
attr = item->getAttribute("distance");
attr = item->getAttribute("shielding");
attr = item->getAttribute("fishing");

			// Make sure we either have abilities or an attribute
			if(!it.abilities->skills[i] && attr.empty())
				continue;
            int32_t val = 0;
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			// Holds the total increased value
			

			// If we have an ability then include that into the value
			if (it.abilities->skills[i])
				val = (int32_t)it.abilities->skills[i];

			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t))))
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
			}

			s << getSkillName(i) << " " << std::showpos << val << std::noshowpos;
			// END ATTRIBUTES MOD
		}
	}
if (item) {
		// BEGIN ATTRIBUTES MOD
		boost::any attr = item->getAttribute(STATS[STAT_MAGICLEVEL]);

		if(it.abilities->stats[STAT_MAGICLEVEL] || !attr.empty())
		{
			if(begin)
			{
				begin = false;
				s << " (";
			}
			else
				s << ", ";

			// Holds the total increased value
			int32_t val = 0;

			// If we have an ability then include that into the value
			if (it.abilities->stats[STAT_MAGICLEVEL])
				val = (int32_t)it.abilities->stats[STAT_MAGICLEVEL];

			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t))))
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
			}

			s << "magic level " << std::showpos << val << std::noshowpos;
		}
	}
if (item) {
	          boost::any attr = item->getAttribute(MANA_REGEN_GAIN);
                if (it.abilities->manaGain || !attr.empty()) 

                {
                    if (begin) 
                    {
                        begin = false;
                        s << " (";
                    } 
                    else
                   s << ", ";

                int32_t val = 0;
                int32_t val1 = 0;

			// If we have an ability then include that into the answer
			if (it.abilities->manaGain)
				val = (int32_t)it.abilities->manaGain;
			
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
}
			// If we have an ability then include that into the answer
			if (it.abilities->manaTicks)
				val1 = (int32_t)it.abilities->manaTicks;
			 boost::any attr = item->getAttribute(MANA_REGEN_TICK);
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val1 += boost::any_cast<int32_t>(attr);
			}
                   // s << "MP " << std::showpos << val << std::noshowpos;
                  s << "MP +"<<val << "/" << val1/1000<< "sec";
                }
        }
if (item) {
	          boost::any attr = item->getAttribute(HEALTH_REGEN_GAIN);
                if (it.abilities->healthGain || !attr.empty())

                 {

                    if (begin) 
                    {
                        begin = false;
                        s << " (";
                    } 
                    else
                        s << ", ";
                    
                  int32_t val = 0;
                int32_t val1 = 0;

			// If we have an ability then include that into the answer
			if (it.abilities->healthGain)
				val = (int32_t)it.abilities->healthGain;
			
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val += boost::any_cast<int32_t>(attr);
}
			// If we have an ability then include that into the answer
			if (it.abilities->healthTicks)
				val1 = (int32_t)it.abilities->healthTicks;
			           boost::any attr = item->getAttribute(HEALTH_REGEN_TICK);
			// Make sure the value exist and that it is either float or integer.
			if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) 
			{
				// Add attribute value to val
				val1 += boost::any_cast<int32_t>(attr);
			}
                  //  s << "HP " << std::showpos << val << std::noshowpos;
                   s << "HP +"<<val <<"/"<<val1/1000<< "sec";
                }
        }
        if (item) {
        boost::any attr2 = item->getAttribute(STAT_PERCENT[STAT_MAXHEALTH]);
            if (it.abilities->statsPercent[STAT_MAXHEALTH] || !attr2.empty())
           
            {
                if (begin)
                {
                    begin = false;
                    s << " (";
                }
                else
                    s << ", ";
                // Holds the total increased value
                int32_t val2 = 0;

                // If we have an ability then include that into the value
                if (it.abilities->statsPercent[STAT_MAXHEALTH])
                    val2 = (int32_t)it.abilities->statsPercent[STAT_MAXHEALTH] -100;
                // Make sure the value exist and that it is either float or integer.
                if (!attr2.empty() && ((attr2.type() == typeid(float)) || (attr2.type() == typeid(int32_t))))
                {
                    // Add attribute value to val
                    val2 += boost::any_cast<int32_t>(attr2);
                }
                s << "max health " << std::showpos << val2 << std::noshowpos<< "%";;
            }
        }
                if (item) {
boost::any attr2 = item->getAttribute(STAT_PERCENT[STAT_MAXMANA]);
            if (it.abilities->statsPercent[STAT_MAXMANA] || !attr2.empty())
           
            {
                if (begin)
                {
                    begin = false;
                    s << " (";
                }
                else
                    s << ", ";
                // Holds the total increased value
                int32_t val2 = 0;

                // If we have an ability then include that into the value
                if (it.abilities->statsPercent[STAT_MAXMANA])
                    val2 = (int32_t)it.abilities->statsPercent[STAT_MAXMANA] -100;
                // Make sure the value exist and that it is either float or integer.
                if (!attr2.empty() && ((attr2.type() == typeid(float)) || (attr2.type() == typeid(int32_t))))
                {
                    // Add attribute value to val
                    val2 += boost::any_cast<int32_t>(attr2);
                }
                s << "max mana " << std::showpos << val2 << std::noshowpos<<"%";;
            }
        }

			int32_t show = it.abilities->absorb[COMBAT_ALL];
			if(!show)
			{
				bool tmp = true;
				for(uint32_t i = (COMBAT_FIRST + 1); i <= COMBAT_LAST; i <<= 1)
				{
					if(!it.abilities->absorb[i])
						continue;

					if(tmp)
					{
						tmp = false;
						if(begin)
						{
							begin = false;
							s << " (";
						}
						else
							s << ", ";

						s << "protection ";
					}
					else
						s << ", ";

					s << getCombatName((CombatType_t)i) << " " << std::showpos << it.abilities->absorb[i] << std::noshowpos << "%";
				}
			}
			else
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "protection all " << std::showpos << show << std::noshowpos << "%";
			}

			show = it.abilities->reflect[REFLECT_CHANCE][COMBAT_ALL];
			if(!show)
			{
				bool tmp = true;
				for(uint32_t i = (COMBAT_FIRST + 1); i <= COMBAT_LAST; i <<= 1)
				{
					if(!it.abilities->reflect[REFLECT_CHANCE][i] || !it.abilities->reflect[REFLECT_PERCENT][i])
						continue;

					if(tmp)
					{
						tmp = false;
						if(begin)
						{
							begin = false;
							s << " (";
						}
						else
							s << ", ";

						s << "reflect: ";
					}
					else
						s << ", ";

					s << it.abilities->reflect[REFLECT_CHANCE][i] << "% for ";
					if(it.abilities->reflect[REFLECT_PERCENT][i] > 99)
						s << "whole";
					else if(it.abilities->reflect[REFLECT_PERCENT][i] >= 75)
						s << "huge";
					else if(it.abilities->reflect[REFLECT_PERCENT][i] >= 50)
						s << "medium";
					else if(it.abilities->reflect[REFLECT_PERCENT][i] >= 25)
						s << "small";
					else
						s << "tiny";

					s << getCombatName((CombatType_t)i);
				}

				if(!tmp)
					s << " damage";
			}
			else
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				int32_t tmp = it.abilities->reflect[REFLECT_PERCENT][COMBAT_ALL];
				s << "reflect: " << show << "% for ";
				if(tmp)
				{
					if(tmp > 99)
						s << "whole";
					else if(tmp >= 75)
						s << "huge";
					else if(tmp >= 50)
						s << "medium";
					else if(tmp >= 25)
						s << "small";
					else
						s << "tiny";
				}
				else
					s << "mixed";

				s << " damage";
			}

			if(it.abilities->speed)
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "speed " << std::showpos << (int32_t)(it.abilities->speed / 2) << std::noshowpos;
			}

			if(it.abilities->invisible)
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "invisibility";
			}

			if(it.abilities->manaShield)
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "mana shield";
			}

			if(hasBitSet(CONDITION_DRUNK, it.abilities->conditionSuppressions))
			{
				if(begin)
				{
					begin = false;
					s << " (";
				}
				else
					s << ", ";

				s << "hard drinking";
			}

			if(!begin)
				s << ")";
		}
	}
	else if(it.isContainer())
		s << " (Vol:" << (int32_t)it.maxItems << ")";
	else if(it.isKey())
		s << " (Key:" << (item ? (int32_t)item->getActionId() : 0) << ")";
	else if(it.isFluidContainer())
	{
		if(subType > 0)
			s << " of " << (items[subType].name.length() ? items[subType].name : "unknown");
		else
			s << ". It is empty";
	}
	else if(it.isSplash())
	{
		s << " of ";
		if(subType > 0 && items[subType].name.length())
			s << items[subType].name;
		else
			s << "unknown";
	}
	else if(it.allowDistRead)
	{
		s << "." << std::endl;
		if(item && !item->getText().empty())
		{
			if(lookDistance <= 4)
			{
				if(!item->getWriter().empty())
				{
					s << item->getWriter() << " wrote";
					time_t date = item->getDate();
					if(date > 0)
						s << " on " << formatDate(date);

					s << ": ";
				}
				else
					s << "You read: ";

				std::string text = item->getText();
				s << text;

				char end = *text.rbegin();
				if(end == '?' || end == '!' || end == '.')
					dot = false;
			}
			else
				s << "You are too far away to read it";
		}
		else
			s << "Nothing is written on it";
	}
	else if(it.levelDoor && item && item->getActionId() >= (int32_t)it.levelDoor && item->getActionId()
		<= ((int32_t)it.levelDoor + g_config.getNumber(ConfigManager::MAXIMUM_DOOR_LEVEL)))
		s << " for level " << item->getActionId() - it.levelDoor;

	if(it.showCharges)
		s << " that has " << subType << " charge" << (subType != 1 ? "s" : "") << " left";

	if(it.showDuration)
	{
		if (item && (item->hasIntegerAttribute("duration") || item->hasInteger64Attribute("decay_timestamp")))
		{
		int32_t duration = item->getDurationLeft() / 1000;
		if (duration != 0)
		{
			s << " that will expire in ";
			if(duration >= 86400)
			{
				uint16_t days = duration / 86400;
				uint16_t hours = (duration % 86400) / 3600;
				s << days << " day" << (days > 1 ? "s" : "");
				if(hours > 0)
					s << " and " << hours << " hour" << (hours > 1 ? "s" : "");
			}
			else if(duration >= 3600)
			{
				uint16_t hours = duration / 3600;
				uint16_t minutes = (duration % 3600) / 60;
				s << hours << " hour" << (hours > 1 ? "s" : "");
				if(hours > 0)
					s << " and " << minutes << " minute" << (minutes > 1 ? "s" : "");
			}
			else if(duration >= 60)
			{
				uint16_t minutes = duration / 60;
				uint16_t seconds = duration % 60;
				s << minutes << " minute" << (minutes > 1 ? "s" : "");
				if(seconds > 0)
					s << " and " << seconds << " second" << (seconds > 1 ? "s" : "");
			}
			else
				s << duration << " second" << (duration > 1 ? "s" : "");
		}
		else
			s << " that is brand-new";
		}
	}

	if(dot)
		s << ".";

	if(it.wieldInfo)
	{
		s << std::endl << "It can only be wielded properly by ";
		if(it.wieldInfo & WIELDINFO_PREMIUM)
			s << "premium ";

		if(it.wieldInfo & WIELDINFO_VOCREQ)
			s << it.vocationString;
		else
			s << "players";

		if(it.wieldInfo & WIELDINFO_LEVEL)
			s << " of level " << (int32_t)it.minReqLevel << " or higher";

		if(it.wieldInfo & WIELDINFO_MAGLV)
		{
			if(it.wieldInfo & WIELDINFO_LEVEL)
				s << " and";
			else
				s << " of";

			s << " magic level " << (int32_t)it.minReqMagicLevel << " or higher";
		}

		s << ".";
	}

	if(lookDistance <= 1 && it.pickupable)
	{
		std::string tmp;
		if(!item)
			tmp = getWeightDescription(it.weight, it.stackable && it.showCount, subType);
		else
			tmp = item->getWeightDescription();

		if(!tmp.empty())
			s << std::endl << tmp;
	}

	if(item && !item->getSpecialDescription().empty())
		s << std::endl << item->getSpecialDescription();
	else if(!it.description.empty() && lookDistance <= 1)
		s << std::endl << it.description;

	std::string str = s.str();
	if(str.find("|PLAYERNAME|") != std::string::npos)
	{
		std::string tmp = "You";
		if(item)
		{
			if(const Player* player = item->getHoldingPlayer())
				tmp = player->getName();
		}

		replaceString(str, "|PLAYERNAME|", tmp);
	}

	if(str.find("|TIME|") != std::string::npos || str.find("|DATE|") != std::string::npos || str.find(
		"|DAY|") != std::string::npos || str.find("|MONTH|") != std::string::npos || str.find(
		"|YEAR|") != std::string::npos || str.find("|HOUR|") != std::string::npos || str.find(
		"|MINUTES|") != std::string::npos || str.find("|SECONDS|") != std::string::npos ||
		str.find("|WEEKDAY|") != std::string::npos || str.find("|YEARDAY|") != std::string::npos)
	{
		time_t now = time(NULL);
		tm* ts = localtime(&now);

		std::ostringstream ss;
		ss << ts->tm_sec;
		replaceString(str, "|SECONDS|", ss.str());

		ss.str("");
		ss << ts->tm_min;
		replaceString(str, "|MINUTES|", ss.str());

		ss.str("");
		ss << ts->tm_hour;
		replaceString(str, "|HOUR|", ss.str());

		ss.str("");
		ss << ts->tm_mday;
		replaceString(str, "|DAY|", ss.str());

		ss.str("");
		ss << (ts->tm_mon + 1);
		replaceString(str, "|MONTH|", ss.str());

		ss.str("");
		ss << (ts->tm_year + 1900);
		replaceString(str, "|YEAR|", ss.str());

		ss.str("");
		ss << ts->tm_wday;
		replaceString(str, "|WEEKDAY|", ss.str());

		ss.str("");
		ss << ts->tm_yday;
		replaceString(str, "|YEARDAY|", ss.str());

		ss.str("");
		ss << ts->tm_hour << ":" << ts->tm_min << ":" << ts->tm_sec;
		replaceString(str, "|TIME|", ss.str());

		ss.str("");
		replaceString(str, "|DATE|", formatDateEx(now));
	}

	return str;
}

std::string Item::getNameDescription(const ItemType& it, const Item* item/* = NULL*/, int32_t subType/* = -1*/, bool addArticle/* = true*/)
{
	if(item)
		subType = item->getSubType();

	std::ostringstream s;
	if(it.loaded || (item && !item->getName().empty()))
	{
		if(subType > 1 && it.stackable && it.showCount)
			s << subType << " " << (item ? item->getPluralName() : it.pluralName);
		else
		{
			if(addArticle)
			{
				if(item && !item->getArticle().empty())
					s << item->getArticle() << " ";
				else if(!it.article.empty())
					s << it.article << " ";
			}

			if(!item)
                        {
                                s << it.name;
                                return s.str();
                        }
                        
	if(item && item->getRarity() >= 3 && item->getRarity() <= 5)
		{s << "rare ";}
	else if(item && item->getRarity() >= 6 && item->getRarity() <= 8)
		{s << "mythic ";}
	else if(item && item->getRarity() >= 9 && item->getRarity() <= 11)
		{s << "legendary ";}
	else if(item && item->getRarity() >= 12 && item->getRarity() <= 14)
		{s << "strange ";}
	else if(item && item->getRarity() >= 15)
		{s << "epic ";}
			s << (item ? item->getName() : it.name);
		}
	}
	else if(it.name.empty())
		s << "an item of type " << it.id << ", please report it to gamemaster";
	else
		s << "an item '" << it.name << "', please report it to gamemaster";

	return s.str();
}

std::string Item::getWeightDescription(double weight, bool stackable, uint32_t count/* = 1*/)
{
	if(weight <= 0)
		return "";

	std::ostringstream s;
	if(stackable && count > 1)
		s << "They weigh " << std::fixed << std::setprecision(2) << weight << " oz.";
	else
		s << "It weighs " << std::fixed << std::setprecision(2) << weight << " oz.";

	return s.str();
}

void Item::setActionId(int32_t aid, bool callEvent/* = true*/)
{
	Tile* tile = NULL;
	if(callEvent)
		tile = getTile();

	if(tile && getActionId())
		g_moveEvents->onRemoveTileItem(tile, this);

	setAttribute("aid", aid);
	if(tile)
		g_moveEvents->onAddTileItem(tile, this);
}

void Item::resetActionId(bool callEvent/* = true*/)
{
	if(!getActionId())
		return;

	Tile* tile = NULL;
	if(callEvent)
		tile = getTile();

	eraseAttribute("aid");
	if(tile)
		g_moveEvents->onAddTileItem(tile, this);
}

void Item::setUniqueId(int32_t uid)
{
	if(getUniqueId())
		return;

	setAttribute("uid", uid);
	ScriptEnviroment::addUniqueThing(this);
}

bool Item::canDecay()
{
        if(isRemoved())
                return false;
 
        if(loadedFromMap && (getUniqueId() || (getActionId() && getContainer())))
                return false;
 
        const ItemType& it = Item::items[id];
        return it.decayTo >= 0 && it.decayTime;
}

void Item::getLight(LightInfo& lightInfo)
{
	const ItemType& it = items[id];
	lightInfo.color = it.lightColor;
	lightInfo.level = it.lightLevel;
}

void Item::__startDecaying()
{
	g_game.startDecay(this);
}

void Item::stopDecaying()
{
	if (items[id].decayType != DECAY_TYPE_TIMESTAMP) {
		g_game.stopDecay(this);
	}
}
void Item::generateSerial()
{
	std::string letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890";
	std::string serial = "";
	for(int32_t i = 1; i < 6; i++)
	{
		int32_t l = rand() % (letters.length() - 1) + 1;
		serial += letters.substr(l, 1);
	}
	serial += "-";
	for(int32_t i = 1; i < 6; i++)
	{
		int32_t l = rand() % (letters.length() - 1) + 1;
		serial += letters.substr(l, 1);
	}
	serial += "-";
	for(int32_t i = 1; i < 6; i++)
	{
		int32_t l = rand() % (letters.length() - 1) + 1;
		serial += letters.substr(l, 1);
	}
	serial += "-";
	for(int32_t i = 1; i < 6; i++)
	{
		int32_t l = rand() % (letters.length() - 1) + 1;
		serial += letters.substr(l, 1);
	}

	std::string key = "serial";
	this->setAttribute(key.c_str(), serial);
	serial = "";
}

void Item::getTooltipStats(const ItemType& it, TooltipDataContainer& tooltipData)
{
	if (!it.abilities) {
		return;
	}

	for (int32_t statId = STAT_MAXHEALTH; statId <= STAT_MAXMANA; ++statId) {
		int32_t stats = it.abilities->statsPercent[statId] - 100;
		if (stats > 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_STATS, stats, statId));
		}
	}
}

void Item::getTooltipSkills(const ItemType& it, TooltipDataContainer& tooltipData)
{
	if (!it.abilities) {
		return;
	}
	for (int32_t skillId = SKILL_FIRST; skillId <= SKILL_LAST; ++skillId) {
		int32_t skills = it.abilities->skills[skillId];
		if (skills != 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_SKILL, skills, skillId));
		}
	}
}

void Item::getTooltipCombats(const ItemType& it, uint32_t combatId, TooltipDataContainer& tooltipData)
{
	if (!it.abilities) {
		return;
	}

	int32_t absorb = it.abilities->absorb[combatId];
	if (absorb != 0) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_RESISTANCES, absorb, combatId));
	}

	int32_t fieldAbsorb = it.abilities->fieldAbsorb[combatId];
	if (fieldAbsorb != 0) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_FIELD_ABSORB, fieldAbsorb, combatId));
	}
}

void Item::getTooltipOther(const ItemType& it, TooltipDataContainer& tooltipData)
{
	if (!it.abilities) {
		return;
	}

	if (it.abilities->speed != 0) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_SPEED, it.abilities->speed));
	}

	if (it.abilities->regeneration) {
		if (it.abilities->healthGain != 0 && it.abilities->healthTicks != 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_HEALTH_REGEN,
				std::to_string(it.abilities->healthGain) + " health points per " +
				std::to_string(it.abilities->healthTicks / 1000) + " second" + (it.abilities->healthTicks == 1000 ? "" : "s")));
		}
		if (it.abilities->manaGain != 0 && it.abilities->manaTicks != 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_MANA_REGEN,
				std::to_string(it.abilities->manaGain) + " mana points per " +
				std::to_string(it.abilities->manaTicks / 1000) + " second" + (it.abilities->manaTicks == 1000 ? "" : "s")));
		}
	}
}

void Item::getTooltipData(Item* item, bool useServerId, uint16_t itemId, uint16_t count, TooltipDataContainer& tooltipData)
{
	const ItemType& it = item ? items[item->getID()] : (useServerId ? items[itemId] : Item::items.getItemIdByClientId(itemId));
 	if (it.id == 0) {
 		return;
 	}
	tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_NAME, (item ? item->getName() : it.name)));
	tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_COUNT, (item ? item->getSubType() : count)));

	if ((item && item->getArmor() != 0) || it.armor != 0) {
		int32_t valueArmor = item ? item->getArmor() : it.armor;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_ARMOR, valueArmor));
	}
	
	if ((item && item->getDamageIncrease() != 0) || it.damageincrease != 0) {
		int32_t valueIncrease = item ? item->getDamageIncrease() : it.damageincrease;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_DAMAGEINCREASE, valueIncrease));
	}
	 
	if ((item && item->getCriticalHitDamage() != 0) || it.criticalhitdamage != 0) {
		int32_t valuehitdamage = item ? item->getCriticalHitDamage() : it.criticalhitdamage;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_CRITICALHITDAMAGE, valuehitdamage));
	}
	 
	if ((item && item->getCriticalHitChance() != 0) || it.criticalHitChance != 0) {
		int32_t valuehitchance = item ? item->getCriticalHitChance() : it.criticalHitChance;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_CRITICALHITCHANCE, valuehitchance));
	}
	
	if ((item && item->getMoreWeaponAttack() != 0) || it.moreweaponattack != 0) {
		int32_t valuemoreweaponattack = item ? item->getMoreWeaponAttack() : it.moreweaponattack;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_MOREWEAPONATTACK, valuemoreweaponattack));
	}
	 
	if ((item && item->getDamageReduction() != 0) || it.damagereduction != 0) {
		int32_t valuereduction = item ? item->getDamageReduction() : it.damagereduction;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_DAMAGEREDUCTION, valuereduction));
	}
	 
	if ((item && item->getDodge() != 0) || it.dodge != 0) {
		int32_t valueDodge = item ? item->getDodge() : it.dodge;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_DODGE, valueDodge));
	}
	 if ((item && item->getLifeLeech() != 0) || it.lifeleech != 0) {
    float valuelifeleech = item ? item->getLifeLeech() : it.lifeleech;
    float displayValue = valuelifeleech / 30.0f;

    if (displayValue > 0) {
        std::ostringstream ss;
        ss << std::fixed << std::setprecision(2) << displayValue;

        tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_LIFELEECH, ss.str())); // Store as string
    }
}
if ((item && item->getManaLeech() != 0) || it.manaleech != 0) {
    float valuemanaleech = item ? item->getManaLeech() : it.manaleech;
    float displayValue = valuemanaleech / 30.0f;

    if (displayValue > 0) {
        std::ostringstream ss;
        ss << std::fixed << std::setprecision(2) << displayValue;

        tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_MANALEECH, ss.str())); // Store as string
    }
}

	 if ((item && item->getAttackSpeed() != 0) || it.attackspeed != 0) {
		int32_t valueattackspeed = item ? item->getAttackSpeed() : it.attackspeed;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_ATTACK_SPEED, valueattackspeed));
	}
	if ((item && item->getBounce() != 0) || it.bounce != 0) {
		int32_t valuebounce = item ? item->getBounce() : it.bounce;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_BOUNCE, valuebounce));
	}
	if ((item && item->getBounceCount() != 0) || it.bouncecount != 0) {
		int32_t valuebouncecount = item ? item->getBounceCount() : it.bouncecount;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_BOUNCECOUNT, valuebouncecount));
	}
	 if ((item && item->getHealingRuneIncrease() != 0) || it.healingruneincrease != 0) {
		int32_t valueruneincrease = item ? item->getHealingRuneIncrease() : it.healingruneincrease;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_HEALINGRUNEINCREASE, valueruneincrease));
	}
	 if ((item && item->getManaRuneIncrease() != 0) || it.manaruneincrease != 0) {
		int32_t valuerunemana = item ? item->getManaRuneIncrease() : it.manaruneincrease;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_MANARUNEINCREASE2, valuerunemana));
	}
	 if ((item && item->getDamagePenetration() != 0) || it.damagepenetration != 0) {
		int32_t valuepenetration = item ? item->getDamagePenetration() : it.damagepenetration;
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_DAMAGEPENETRATION, valuepenetration));
	}

	if (it.isRune()) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_CHARGES, std::max<uint32_t>(1, (item ? item->getSubType() : it.charges))));
		if (!it.runeSpellName.empty()) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_RUNE_NAME, it.runeSpellName));
		}
		if (it.runeLevel > 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_RUNE_LEVEL, it.runeLevel));
		}
		if (it.runeMagLevel > 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_RUNE_LEVEL, it.runeMagLevel));
		}
	}
	else if (it.weaponType != WEAPON_NONE) {
		int32_t valueAttack = item ? item->getAttack() : it.attack;
		int32_t valueDefense = 0;
		if (item) {
			valueDefense = item->getDefense() + item->getExtraDefense();
		}
		else {
			valueDefense = it.defense + it.extraDefense;
		}

		item ? item->getDefense() : it.defense;
		if (it.weaponType == WEAPON_DIST || it.weaponType == WEAPON_WAND || (valueAttack != 0 || valueDefense != 0)) {
			if (valueAttack != 0) {
				tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_ATTACK, valueAttack));
			}
			if (valueDefense != 0) {
				tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_DEFENSE, valueDefense));
			}
			if (it.shootRange != 0) {
				tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_SHOOTRANGE, it.shootRange));
			}
		}
		}
	else if (it.isFluidContainer()) {
		if (item && item->getFluidType() != 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_FLUIDTYPE, items[item->getFluidType()].name));
		}
		else {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_FLUIDTYPE, "It is empty."));
		}
	}
	else if (it.isContainer()) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_CONTAINER_SIZE, it.maxItems));
	}
	else if (it.isKey() && item) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_KEY, item->getActionId()));
	}
	else if (it.charges > 0) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_CHARGES, std::max<uint32_t>(1, (item ? item->getSubType() : it.charges))));
	}
	else if (it.showDuration) {
		std::ostringstream s;
		if (item && item->hasIntegerAttribute("duration")) {
			int32_t duration = item->getDuration() / 1000;
			s << "That has energy for ";
			if (duration >= 120) {
				s << duration / 60 << " minutes left";
			}
			else if (duration > 60) {
				s << "1 minute left";
			}
			else {
				s << "less than a minute left";
			}
		}
		else {
			s << "That is brand-new.";
		}
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_DURATION, s.str()));
	}
	if (it.wieldInfo != 0) {
		std::ostringstream s;
		s << std::endl << "It can only be wielded properly by ";
		if (it.wieldInfo & WIELDINFO_PREMIUM) {
			s << "premium ";
		}
		if (it.wieldInfo & WIELDINFO_VOCREQ) {
			s << it.vocationString;
		}
		else {
			s << "players";
		}
		if (it.wieldInfo & WIELDINFO_LEVEL) {
			s << " of level " << static_cast<int>(it.minReqLevel) << " or higher";
		}
		if (it.wieldInfo & WIELDINFO_MAGLV) {
			if (it.wieldInfo & WIELDINFO_LEVEL) {
				s << " and";
			}
			else {
				s << " of";
			}
			s << " magic level " << static_cast<int>(it.minReqMagicLevel) << " or higher";
		}
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_WIELDINFO, s.str()));
	}
	if (item && item->getSpecialDescription() != "") {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_TEXT, item->getSpecialDescription()));
	}
	else if (it.description.length() > 0) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_TEXT, it.description));
	}

	if (it.pickupable) {
		double weight = (item ? item->getWeight() : it.weight);
		if (weight > 0) {
			tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_WEIGHT, getWeightDescription(weight, it.stackable)));
		}
	}

	if (item) {
		item->getItemAttribute(tooltipData, TOOLTIP_ATTRIBUTE_RARITY, "rarity");
	}

	for(uint32_t combatId = (COMBAT_FIRST + 1); combatId <= COMBAT_LAST; combatId <<= 1) {
		getTooltipCombats(it, combatId, tooltipData);
	}

	int32_t magicLevel = it.abilities ? it.abilities->stats[STAT_MAGICLEVEL] : 0;
	if (item) {
		boost::any attr;

attr = item->getAttribute("fist");
attr = item->getAttribute("club");
attr = item->getAttribute("sword");
attr = item->getAttribute("axe");
attr = item->getAttribute("distance");
attr = item->getAttribute("shielding");
attr = item->getAttribute("fishing");
		if (!attr.empty() && ((attr.type() == typeid(float)) || (attr.type() == typeid(int32_t)))) {
			magicLevel += boost::any_cast<int32_t>(attr);
		}
	}

	if (magicLevel != 0) {
		tooltipData.push_back(TooltipData(TOOLTIP_ATTRIBUTE_STATS, magicLevel, STAT_MAGICLEVEL));
	}

	getTooltipStats(it, tooltipData);
	getTooltipSkills(it, tooltipData);
	getTooltipOther(it, tooltipData);
}

void Item::getItemAttribute(TooltipDataContainer& tooltipData, ItemTooltipAttributes_t id, const std::string& attribute)
{
	bool ok = false;
	const auto rarityId = getIntegerAttribute(attribute, ok);
	if (!rarityId || !ok) {
		return;
	}

	tooltipData.push_back(TooltipData(id, rarityId));
}

std::string Item::getSetName() const
{
        std::string ret;
        uint32_t set = getSetPart();
        switch(set)
        {
                case 1:
                {
                        ret = "Bloodforge set"; // level 1400
                        break;
                }
 
                case 2:
                {
                        ret = "Forsaken set"; // level 1800 same as thorn set 
                        break;
                }
               
                case 3:
                {
                        ret = "Souls set"; // level 2500 
                        break;
                }
 
                case 4:
                {
                        ret = "Serenity set"; // level 3500 same as titan wrath set
                        break;
                }
                case 5:
                {
                        ret = "Thorn set";
                        break;
                }
                case 6:
                {
                        ret = "Sunwalker set";
                        break;
                }
                case 7:
                {
                        ret = "Eclipse set";
                        break;
                }
                default:
                {
                        ret = "Error";
                        break;
                }
        }
 
        return ret;
}
