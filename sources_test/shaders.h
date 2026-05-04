#ifndef FS_SHADERS_H
#define FS_SHADERS_H

class Shader
{
	public:
		Shader(std::string _name, uint16_t _id, uint16_t _clientId, int32_t _speed,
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
		uint16_t id;
		bool premium;
};

typedef std::list<Shader*> ShaderList;
class Shaders
{
	public:
		virtual ~Shaders() {clear();}
		static Shaders* getInstance()
		{
			static Shaders instance;
			return &instance;
		}

		void clear();
		bool reload();

		bool loadFromXml();
		bool parseShaderNode(xmlNodePtr p);

		inline ShaderList::const_iterator getFirstShader() const {return shaders.begin();}
		inline ShaderList::const_iterator getLastShader() const {return shaders.end();}

		Shader* getShaderByID(uint16_t id); 
		Shader* getShaderByName(const std::string& name);

		uint8_t getShaderCount() const {return (uint8_t)shaders.size();}
		bool isPremium() const;
		
	private:
		ShaderList shaders;
};
#endif
