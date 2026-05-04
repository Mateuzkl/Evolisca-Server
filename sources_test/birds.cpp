#include "otpch.h"

#include "birds.h"
#include <boost/lexical_cast.hpp>
#include "tools.h"

bool Birds::reload()
{
	birds.clear();
	return loadFromXml();
}

void Birds::clear()
{
	for(BirdList::iterator it = birds.begin(); it != birds.end(); it++)
		delete *it;

	birds.clear();
}

bool Birds::loadFromXml()
{
	xmlDocPtr doc = xmlParseFile(getFilePath(FILE_TYPE_XML, "birds.xml").c_str());
	if(!doc)
	{
		std::clog << "[Warning - birds::loadFromXml] Cannot load birds file." << std::endl;
		std::clog << getLastXMLError() << std::endl;
		return false;
	}

	xmlNodePtr p, root = xmlDocGetRootElement(doc);
	if(xmlStrcmp(root->name,(const xmlChar*)"birds"))
	{
		std::clog << "[Error - Mounts::loadFromXml] Malformed birds file.[mainTag]" << std::endl;
		xmlFreeDoc(doc);
		return false;
	}

	p = root->children;
	while(p)
	{
		parseBirdsNode(p);
		p = p->next;
	}

	xmlFreeDoc(doc);
	return true;
}

bool Birds::parseBirdsNode(xmlNodePtr p)
{
	if(xmlStrcmp(p->name, (const xmlChar*)"bird"))
		return false;

	int32_t intValue;
	std::string strValue;

	uint8_t birdId = 0;
	if(readXMLInteger(p, "id", intValue))
		birdId = intValue;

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

	if(!birdId)
	{
		std::clog << "[Error - Birds::parseBirdsNode] Entry without birdId" << std::endl;
		return false;
	}

	if(!clientId)
	{
		std::clog << "[Error - Mounts::parseBirdsNode] Entry without clientId" << std::endl;
		return false;
	}

	Bird* bird = new Bird(name, birdId, clientId,
		speed, premium, storageId, storageValue);
	if(!bird)
		return false;

	birds.push_back(bird);
	return true;
}

Bird* Birds::getBirdByID(uint8_t id)
{
	if(!id)
		return NULL;

	for(BirdList::const_iterator it = birds.begin(); it != birds.end(); it++)
	{
		if((*it)->getId() == id)
			return (*it);
	}

	return NULL;
}

Bird* Birds::getBirdByClientID(uint16_t cid)
{
	if(!cid)
		return NULL;

	for(BirdList::const_iterator it = birds.begin(); it != birds.end(); it++)
	{
		if((*it)->getClientId() == cid)
			return (*it);
	}

	return NULL;
}

Bird* Birds::getBirdByName(const std::string& name) 
{
	if(name.length() < 0)
		return NULL;

	for(BirdList::const_iterator it = birds.begin(); it != birds.end(); it++)
	{
		if((*it)->getName() == name)
			return (*it);
	}

	return NULL;
}

bool Birds::isPremium() const
{
	for(BirdList::const_iterator it = birds.begin(); it != birds.end(); it++)
	{
		if(!(*it)->isPremium())
			return false;
	}

	return true;
}





































