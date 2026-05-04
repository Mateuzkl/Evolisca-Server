#ifndef FS_BIRDS_H
#define FS_BIRDS_H

class Bird
{
	public:
		Bird(std::string _name, uint16_t _id, uint16_t _clientId, int32_t _speed,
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

typedef std::list<Bird*> BirdList;
class Birds
{
	public:
		virtual ~Birds() {clear();}
		static Birds* getInstance()
		{
			static Birds instance;
			return &instance;
		}

		void clear();
		bool reload();

		bool loadFromXml();
		bool parseBirdsNode(xmlNodePtr p);

		inline BirdList::const_iterator getFirstBird() const {return birds.begin();}
		inline BirdList::const_iterator getLastBird() const {return birds.end();}

		Bird* getBirdByID(uint8_t id); 
		Bird* getBirdByClientID(uint16_t id); 
		Bird* getBirdByName(const std::string& name);

		uint8_t getBirdCount() const {return (uint8_t)birds.size();}
		bool isPremium() const;
		
	private:
		BirdList birds;
};
#endif
