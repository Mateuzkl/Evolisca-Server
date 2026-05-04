#ifndef FS_WINGS_H
#define FS_WINGS_H

class Wing
{
	public:
		Wing(std::string _name, uint16_t _id, uint16_t _clientId, int32_t _speed,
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

typedef std::list<Wing*> WingList;
class Wings
{
	public:
		virtual ~Wings() {clear();}
		static Wings* getInstance()
		{
			static Wings instance;
			return &instance;
		}

		void clear();
		bool reload();

		bool loadFromXml();
		bool parseWingsNode(xmlNodePtr p);

		inline WingList::const_iterator getFirstWing() const {return wings.begin();}
		inline WingList::const_iterator getLastWing() const {return wings.end();}

		Wing* getWingByID(uint8_t id); 
		Wing* getWingByClientID(uint16_t id); 
		Wing* getWingByName(const std::string& name);

		uint8_t getWingCount() const {return (uint8_t)wings.size();}
		bool isPremium() const;
		
	private:
		WingList wings;
};
#endif
