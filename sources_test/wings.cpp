#include "otpch.h"

#include "wings.h"
#include <boost/lexical_cast.hpp>
#include "tools.h"

bool Wings::reload()
{
	wings.clear();
	return loadFromXml();
}

void Wings::clear()
{
	for(WingList::iterator it = wings.begin(); it != wings.end(); it++)
		delete *it;

	wings.clear();
}

bool Wings::loadFromXml()
{
	xmlDocPtr doc = xmlParseFile(getFilePath(FILE_TYPE_XML, "wings.xml").c_str());
	if(!doc)
	{
		std::clog << "[Warning - wings::loadFromXml] Cannot load wings file." << std::endl;
		std::clog << getLastXMLError() << std::endl;
		return false;
	}

	xmlNodePtr p, root = xmlDocGetRootElement(doc);
	if(xmlStrcmp(root->name,(const xmlChar*)"wings"))
	{
		std::clog << "[Error - Mounts::loadFromXml] Malformed wings file.[mainTag]" << std::endl;
		xmlFreeDoc(doc);
		return false;
	}

	p = root->children;
	while(p)
	{
		parseWingsNode(p);
		p = p->next;
	}

	xmlFreeDoc(doc);
	return true;
}

bool Wings::parseWingsNode(xmlNodePtr p)
{
	if(xmlStrcmp(p->name, (const xmlChar*)"wing"))
		return false;

	int32_t intValue;
	std::string strValue;

	uint8_t wingId = 0;
	if(readXMLInteger(p, "id", intValue))
		wingId = intValue;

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

	if(!wingId)
	{
		std::clog << "[Error - Wings::parseWingsNode] Entry without wingId" << std::endl;
		return false;
	}

	if(!clientId)
	{
		std::clog << "[Error - Mounts::parseWingsNode] Entry without clientId" << std::endl;
		return false;
	}

	Wing* wing = new Wing(name, wingId, clientId,
		speed, premium, storageId, storageValue);
	if(!wing)
		return false;

	wings.push_back(wing);
	return true;
}

Wing* Wings::getWingByID(uint8_t id)
{
	if(!id)
		return NULL;

	for(WingList::const_iterator it = wings.begin(); it != wings.end(); it++)
	{
		if((*it)->getId() == id)
			return (*it);
	}

	return NULL;
}

Wing* Wings::getWingByClientID(uint16_t cid)
{
	if(!cid)
		return NULL;

	for(WingList::const_iterator it = wings.begin(); it != wings.end(); it++)
	{
		if((*it)->getClientId() == cid)
			return (*it);
	}

	return NULL;
}

Wing* Wings::getWingByName(const std::string& name) 
{
	if(name.length() < 0)
		return NULL;

	for(WingList::const_iterator it = wings.begin(); it != wings.end(); it++)
	{
		if((*it)->getName() == name)
			return (*it);
	}

	return NULL;
}

bool Wings::isPremium() const
{
	for(WingList::const_iterator it = wings.begin(); it != wings.end(); it++)
	{
		if(!(*it)->isPremium())
			return false;
	}

	return true;
}





































