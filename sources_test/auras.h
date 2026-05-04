#ifndef FS_AURAS_H
#define FS_AURAS_H

class Aura
{
	public:
		Aura(std::string _name, uint16_t _id, uint16_t _clientId, int32_t _speed,
			bool _premium, std::string _storageId, std::string _storageValue)
		{
			name = _name;
			storageId = _storageId;
			storageValue = _storageValue;

			speed = _speed;
			clientId = _clientId;
			id = _id;
			premium = _premium;
		}

		bool isTamed(Player* player) const;

		uint16_t getId() const {return id;}
		const std::string& getName() const {return name;}
		uint32_t getSpeed() const {return speed;}
		uint16_t getClientId() const {return clientId;}
		bool isPremium() const {return premium;}
		std::string name, storageId, storageValue;
		int32_t speed;
		uint16_t clientId;
		uint8_t id;
		bool premium;
};

typedef std::list<Aura*> AuraList;
class Auras
{
	public:
		virtual ~Auras() {clear();}
		static Auras* getInstance()
		{
			static Auras instance;
			return &instance;
		}

		void clear();
		bool reload();

		bool loadFromXml();
		bool parseAurasNode(xmlNodePtr p);

		inline AuraList::const_iterator getFirstAura() const {return auras.begin();}
		inline AuraList::const_iterator getLastAura() const {return auras.end();}

		Aura* getAuraByID(uint8_t id); 
		Aura* getAuraByClientID(uint16_t id); 
		Aura* getAuraByName(const std::string& name);

		uint8_t getAuraCount() const {return (uint8_t)auras.size();}
		bool isPremium() const;
		
	private:
		AuraList auras;
};
#endif
