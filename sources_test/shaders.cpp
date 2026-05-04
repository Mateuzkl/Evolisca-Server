#include "otpch.h"

#include "shaders.h"

#include "tools.h"

bool Shaders::reload()
{
	shaders.clear();
	return loadFromXml();
}

void Shaders::clear()
{
	for(ShaderList::iterator it = shaders.begin(); it != shaders.end(); it++)
		delete *it;

	shaders.clear();
}

bool Shaders::loadFromXml()
{
	xmlDocPtr doc = xmlParseFile(getFilePath(FILE_TYPE_XML, "shaders.xml").c_str());
	if(!doc)
	{
		std::clog << "[Warning - shaders::loadFromXml] Cannot load shaders file." << std::endl;
		std::clog << getLastXMLError() << std::endl;
		return false;
	}

	xmlNodePtr p, root = xmlDocGetRootElement(doc);
	if(xmlStrcmp(root->name,(const xmlChar*)"shaders"))
	{
		std::clog << "[Error - Mounts::loadFromXml] Malformed shaders file.[mainTag]" << std::endl;
		xmlFreeDoc(doc);
		return false;
	}

	p = root->children;
	while(p)
	{
		parseShaderNode(p);
		p = p->next;
	}

	xmlFreeDoc(doc);
	return true;
}

bool Shaders::parseShaderNode(xmlNodePtr p)
{
	if(xmlStrcmp(p->name, (const xmlChar*)"shader"))
		return false;

	int32_t intValue;
	std::string strValue;

	uint16_t shaderId = 0;
	if(readXMLInteger(p, "id", intValue))
		shaderId = intValue;

	std::string name;
	if(readXMLString(p, "name", strValue))
		name = strValue;

	uint16_t clientId = 0;
	if(readXMLInteger(p, "clientid", intValue) || readXMLInteger(p, "clientId", intValue) || readXMLInteger(p, "cid", intValue))
		clientId = intValue;

	int32_t speed = 0;
	if(readXMLInteger(p, "speed", intValue))
		speed = intValue;

	bool premium = true;
	if(readXMLString(p, "premium", strValue))
		premium = booleanString(strValue);

	std::string storageId, storageValue;
	if(readXMLString(p, "quest", strValue))
	{
		storageId = strValue;
		storageValue = "1";
	}
	else
	{
		if(readXMLString(p, "storageId", strValue))
			storageId = strValue;

		if(readXMLString(p, "storageValue", strValue))
			storageValue = strValue;
	}

	if(!shaderId)
	{
		std::clog << "[Error - Shaders::parseShaderNode] Entry without shaderId" << std::endl;
		return false;
	}

	if(!clientId)
	{
		std::clog << "[Error - Mounts::parseShaderNode] Entry without clientId" << std::endl;
		return false;
	}

	Shader* shader = new Shader(name, shaderId, clientId,
		speed, premium, storageId, storageValue);
	if(!shader)
		return false;

	shaders.push_back(shader);
	return true;
}

Shader* Shaders::getShaderByID(uint16_t id)
{
	if(!id)
		return NULL;

	for(ShaderList::const_iterator it = shaders.begin(); it != shaders.end(); it++)
	{
		if((*it)->getId() == id)
			return (*it);
	}

	return NULL;
}

Shader* Shaders::getShaderByName(const std::string& name) 
{
	auto shaderName = name.c_str();
	for(ShaderList::const_iterator it = shaders.begin(); it != shaders.end(); it++)
	{
		if(strcasecmp(shaderName, (*it)->getName().c_str()) == 0) {
			return (*it);
		}
	}

	return NULL;
}

bool Shaders::isPremium() const
{
	for(ShaderList::const_iterator it = shaders.begin(); it != shaders.end(); it++)
	{
		if(!(*it)->isPremium())
			return false;
	}

	return true;
}