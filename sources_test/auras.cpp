#include "otpch.h"

#include "auras.h"
#include "tools.h"

bool Auras::reload()
{
	auras.clear();
	return loadFromXml();
}

void Auras::clear()
{
	for(AuraList::iterator it = auras.begin(); it != auras.end(); it++)
		delete *it;

	auras.clear();
}

bool Auras::loadFromXml()
{
	xmlDocPtr doc = xmlParseFile(getFilePath(FILE_TYPE_XML, "auras.xml").c_str());
	if(!doc)
	{
		std::clog << "[Warning - auras::loadFromXml] Cannot load auras file." << std::endl;
		std::clog << getLastXMLError() << std::endl;
		return false;
	}

	xmlNodePtr p, root = xmlDocGetRootElement(doc);
	if(xmlStrcmp(root->name,(const xmlChar*)"auras"))
	{
		std::clog << "[Error - Mounts::loadFromXml] Malformed auras file.[mainTag]" << std::endl;
		xmlFreeDoc(doc);
		return false;
	}

	p = root->children;
	while(p)
	{
		parseAurasNode(p);
		p = p->next;
	}

	xmlFreeDoc(doc);
	return true;
}

bool Auras::parseAurasNode(xmlNodePtr p)
{
	if(xmlStrcmp(p->name, (const xmlChar*)"aura"))
		return false;

	int32_t intValue;
	std::string strValue;

	uint8_t auraId = 0;
	if(readXMLInteger(p, "id", intValue))
		auraId = intValue;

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

	if(!auraId)
	{
		std::clog << "[Error - Auras::parseAurasNode] Entry without auraId" << std::endl;
		return false;
	}

	if(!clientId)
	{
		std::clog << "[Error - Mounts::parseAurasNode] Entry without clientId" << std::endl;
		return false;
	}

	Aura* aura = new Aura(name, auraId, clientId,
		speed, premium, storageId, storageValue);
	if(!aura)
		return false;

	auras.push_back(aura);
	return true;
}

Aura* Auras::getAuraByID(uint8_t id)
{
	if(!id)
		return NULL;

	for(AuraList::const_iterator it = auras.begin(); it != auras.end(); it++)
	{
		if((*it)->getId() == id)
			return (*it);
	}

	return NULL;
}

Aura* Auras::getAuraByClientID(uint16_t cid)
{
	if(!cid)
		return NULL;

	for(AuraList::const_iterator it = auras.begin(); it != auras.end(); it++)
	{
		if((*it)->getClientId() == cid)
			return (*it);
	}

	return NULL;
}

Aura* Auras::getAuraByName(const std::string& name) 
{
	if(name.length() < 0)
		return NULL;

	for(AuraList::const_iterator it = auras.begin(); it != auras.end(); it++)
	{
		if((*it)->getName() == name)
			return (*it);
	}

	return NULL;
}

bool Auras::isPremium() const
{
	for(AuraList::const_iterator it = auras.begin(); it != auras.end(); it++)
	{
		if(!(*it)->isPremium())
			return false;
	}

	return true;
}





































