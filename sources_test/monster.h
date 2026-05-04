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

#ifndef __MONSTER__
#define __MONSTER__

#include "otsystem.h"
#include "monsters.h"
#include "raids.h"
#include "tile.h"

class Creature;
class Game;
class Spawn;

enum TargetSearchType_t
{
	TARGETSEARCH_DEFAULT,
	TARGETSEARCH_RANDOM,
	TARGETSEARCH_ATTACKRANGE,
	TARGETSEARCH_NEAREST
};

typedef std::list<Creature*> CreatureList;
typedef std::list<std::string> NameList;

class Monster : public Creature
{
	private:
		Monster(MonsterType* _mType, bool spawning, bool illusion, int32_t dungeonLevel = 0, bool unique = false);

	public:
#ifdef __ENABLE_SERVER_DIAGNOSTIC__
		static uint32_t monsterCount;
#endif
		virtual ~Monster();
		static Monster* createMonster(const std::string& name, int32_t dungeonLevel); //dungeon
		static Monster* createMonster(MonsterType* mType, bool spawning = false, bool illusion = false, bool unique = false);
		static Monster* createMonster(const std::string& name);

		virtual Monster* getMonster() {return this;}
		virtual const Monster* getMonster() const {return this;}
		virtual CreatureType_t getType() const {return CREATURETYPE_MONSTER;}

		static uint32_t monsterAutoID;
		void setID() override
		{
			if(id == 0) {
				id = monsterAutoID++;
			}
		}
		std::string boostedCreatureName = "";
		int boostEXP = 0;
		virtual uint32_t rangeId() {return MONSTER_ID_RANGE;}
		static AutoList<Monster> autoList;
		static AutoList<Monster> dungeonList;

		void addList() {
		  autoList[id] = this;
		  if(mType->dungeon) {
		    dungeonList[id] = this;
		  }
		}
		void removeList() {
		  autoList.erase(id);
		  if(mType->dungeon) {
		    dungeonList.erase(id);
		  }
		}

		virtual const std::string& getName() const {return mType->name;}
		virtual const std::string& getNameDescription() const {return mType->nameDescription;}
		virtual std::string getDescription(int32_t, Player*) const {return mType->nameDescription + ".";}

		virtual RaceType_t getRace() const {return mType->race;}
		virtual int32_t getArmor() const {return mType->armor;}
		virtual int32_t getDefense() const {return mType->defense;}
		virtual MonsterType* getMonsterType() const {return mType;}
		virtual bool isPushable() const;
		virtual bool isBlocked() const;
		virtual bool isAttackable() const;
		virtual bool isImmune(CombatType_t type) const;
		bool isEliminable() const {return mType->eliminable;}

		bool canPushItems() const {return mType->canPushItems;}
		bool canPushCreatures() const {return mType->canPushCreatures;}
		bool isHostile() const;
		bool isPassive() const {return mType->isPassive;}
		virtual bool isWalkable() const;
		uint32_t getManaCost() const {return mType->manaCost;}
		bool hasRecentBattle() const {return lastDamage && (uint64_t)OTSYS_TIME() < (lastDamage + 30000);}

		void setSpawn(Spawn* _spawn) {spawn = _spawn;}
		void setRaid(Raid* _raid) {raid = _raid;}

		virtual void onTarget(Creature* target);
		virtual void onTargetDisappear(bool isLogout);
		virtual void onTargetDrain(Creature* target, int32_t points);

		virtual void onCreatureAppear(const Creature* creature);
		virtual void onCreatureDisappear(const Creature* creature, bool isLogout);
		virtual void onCreatureMove(const Creature* creature, const Tile* newTile, const Position& newPos,
			const Tile* oldTile, const Position& oldPos, bool teleport);

		virtual void drainHealth(Creature* attacker, CombatType_t combatType, int32_t damage);
		virtual void changeHealth(int32_t healthChange);
		virtual bool getNextStep(Direction& dir, uint32_t& flags);
		virtual void onFollowCreatureComplete(const Creature* creature);

		virtual void onThink(uint32_t interval);

		virtual bool challengeCreature(Creature* creature);
		virtual bool provokeCreature(Creature* creature);
		virtual bool convinceCreature(Creature* creature);

		virtual void resetLight();
		virtual bool getCombatValues(int32_t& min, int32_t& max);

		virtual void onAttacking(uint32_t interval);
		virtual void doAttacking(uint32_t interval);
		virtual bool hasExtraSwing() {return extraMeleeAttack;}

		bool searchTarget(TargetSearchType_t searchType = TARGETSEARCH_DEFAULT);
		bool selectTarget(Creature* creature);

		const CreatureList& getTargetList() {return targetList;}
		const CreatureList& getFriendList() {return friendList;}

		bool isTarget(Creature* creature);
		bool isFriend(const Creature* creature);
		bool isOpponent(const Creature* creature);
		bool getIdleStatus() const {return isIdle;}
		bool isFleeing() const;
		bool hasRaid() const {return raid != NULL;}
		int32_t getSkulled() const {return mType->skulled;}
		int32_t getEvented() const {return mType->evented;} //from 1 to 8 for cursed chest system
		int32_t getDungeon() const {return mType->dungeon;}
		int32_t getMonsterPower() const {return mType->power;}
		virtual bool gotManashield() const {return (manaMax > 0);}
		int32_t getDamagePenetration() const {return damagepenetration;}
		int32_t getDamageReduction() const {return damagereduction;}

		virtual BlockType_t blockHit(Creature* attacker, CombatType_t combatType, int32_t& damage,
			bool checkDefense = false, bool checkArmor = false, bool reflect = true, bool field = false, bool element = false);

		int32_t getMonsterLevel() const {return level;}

		//MS
		void addAttackList(std::string name);
		void setAttackPlayer(bool state);

	private:
		CreatureList targetList;
		CreatureList friendList;

		MonsterType* mType;

		int32_t healthMin;
		int32_t minCombatValue;
		int32_t maxCombatValue;
		uint32_t attackTicks;
		uint32_t targetTicks;
		uint32_t targetChangeTicks;
		uint32_t defenseTicks;
		uint32_t yellTicks;
		int32_t targetChangeCooldown;
		uint64_t lastDamage;
		bool resetTicks;
		bool isIdle;
		bool extraMeleeAttack;
		uint32_t level = 0;
		uint64_t experience = 0;
		int32_t looting = 0;
		uint32_t damagepenetration = 0;
		uint32_t damagereduction = 0;
		int32_t targetDistance;

		Spawn* spawn;
		Raid* raid;
		
		bool targetPlayers; //MS
		NameList namelist;

		bool isMasterInRange;
		bool teleportToMaster;

		virtual void onCreatureEnter(Creature* creature);
		virtual void onCreatureLeave(Creature* creature);
		void onCreatureFound(Creature* creature, bool pushFront = false);

		bool doTeleportToMaster();
		void updateLookDirection();

		void updateTargetList();
		void clearTargetList();
		void clearFriendList();

		virtual bool onDeath();
		virtual Item* createCorpse(DeathList deathList);
		bool despawn();
		bool inDespawnRange(const Position& pos);

		void setIdle(bool _idle);
		void updateIdleStatus();

		virtual void onAddCondition(ConditionType_t type, bool hadCondition);
		virtual void onEndCondition(ConditionType_t type, ConditionId_t id);
		virtual void onCreatureConvinced(const Creature* convincer, const Creature* creature);

		bool canUseAttack(const Position& pos, const Creature* target) const;
		bool canUseSpell(const Position& pos, const Position& targetPos,
			const spellBlock_t& sb, uint32_t interval, bool& inRange);
		bool getRandomStep(const Position& creaturePos, Direction& dir);
		bool getDanceStep(const Position& creaturePos, Direction& dir,
			bool keepAttack = true, bool keepDistance = true);
		bool isInSpawnRange(const Position& toPos);
		bool canWalkTo(Position pos, Direction dir);

		bool pushItem(Item* item, int32_t radius);
		void pushItems(Tile* tile);
		bool pushCreature(Creature* creature);
		void pushCreatures(Tile* tile);

		void onThinkTarget(uint32_t interval);
		void onThinkYell(uint32_t interval);
		void doHealing(uint32_t interval);

		virtual uint64_t getLostExperience() const {return ((skillLoss ? experience : 0));}
		virtual void dropLoot(Container* corpse);
		virtual uint32_t getDamageImmunities() const {return mType->damageImmunities;}
		virtual uint32_t getConditionImmunities() const {return mType->conditionImmunities;}
		virtual uint16_t getLookCorpse() {return mType->lookCorpse;}
		virtual uint16_t getLookCorpse() const {return mType->lookCorpse;}
		virtual void getPathSearchParams(const Creature* creature, FindPathParams& fpp) const;
		virtual bool useCacheMap() const {return true;}
};
#endif
