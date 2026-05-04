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
#include "tools.h"

#include <iostream>
#include <iomanip>
#include <ctime>


//std::put_time for old GCC
#if __GNUC__ && __GNUC__ < 5
#include <ostream>  // std::basic_ostream
#include <ios>      // std::ios_base
#include <locale>   // std::use_facet, std::time_put
#include <iterator> // std::ostreambuf_iterator

template<typename CharT>
struct _put_time
{
	const std::tm* time;
	const char* fmt;
};

template<typename CharT>
inline _put_time<CharT>
put_time(const std::tm* time, const CharT* fmt)
{
	return { time, fmt };
}

template<typename CharT, typename Traits>
std::basic_ostream<CharT, Traits>&
operator<<(std::basic_ostream<CharT, Traits>& os, _put_time<CharT> f)
{
	typedef typename std::ostreambuf_iterator<CharT, Traits> Iter;
	typedef std::time_put<CharT, Iter> TimePut;

	const CharT* const fmt_end = f.fmt + Traits::length(f.fmt);
	const TimePut& mp = std::use_facet<TimePut>(os.getloc());

	std::ios_base::iostate err = std::ios_base::goodbit;
	try {
		if(mp.put(Iter(os.rdbuf()), os, os.fill(), f.time, f.fmt, fmt_end).failed())
			err |= std::ios_base::badbit;
	} catch(...) {
		err |= std::ios_base::badbit;
	}

	if(err)
		os.setstate(err);

	return os;
}

#endif

#include <boost/filesystem.hpp>
#include "sha1.h"
#include <random>

#include "vocation.h"
#include "configmanager.h"

extern ConfigManager g_config;

std::string transformToSHA1(std::string plainText, bool upperCase)
{
	SHA1 sha1;
	unsigned sha1Hash[5];
	std::stringstream hexStream;

	sha1.Input((const uint8_t*)plainText.c_str(), plainText.length());
	sha1.Result(sha1Hash);

	hexStream.flags(std::ios::hex | std::ios::uppercase);
	for(uint32_t i = 0; i < 5; ++i)
		hexStream << std::setw(8) << std::setfill('0') << (uint32_t)sha1Hash[i];

	std::string hexStr = hexStream.str();
	if(!upperCase)
		toLowerCaseString(hexStr);

	return hexStr;
}

void _encrypt(std::string& str, bool upperCase)
{
	switch(g_config.getNumber(ConfigManager::ENCRYPTION))
	{
		case ENCRYPTION_SHA1:
			str = transformToSHA1(str, upperCase);
			break;
		default:
		{
			if(upperCase)
				std::transform(str.begin(), str.end(), str.begin(), upchar);

			break;
		}
	}
}

bool encryptTest(std::string plain, std::string& hash)
{
	std::transform(hash.begin(), hash.end(), hash.begin(), upchar);
	_encrypt(plain, true);
	return plain == hash;
}

bool replaceString(std::string& text, const std::string& key, const std::string& value)
{
	if(text.find(key) == std::string::npos)
		return false;

	std::string::size_type start = 0, pos = 0;
	while((start = text.find(key, pos)) != std::string::npos)
	{
		text.replace(start, key.size(), value);
		pos = start + value.size();
	}

	return true;
}

void trim_right(std::string& source, const std::string& t)
{
	source.erase(source.find_last_not_of(t) + 1);
}

void trim_left(std::string& source, const std::string& t)
{
	source.erase(0, source.find_first_not_of(t));
}

void toLowerCaseString(std::string& source)
{
	std::transform(source.begin(), source.end(), source.begin(), tolower);
}

void toUpperCaseString(std::string& source)
{
	std::transform(source.begin(), source.end(), source.begin(), upchar);
}

std::string asLowerCaseString(const std::string& source)
{
	std::string s = source;
	toLowerCaseString(s);
	return s;
}

std::string asUpperCaseString(const std::string& source)
{
	std::string s = source;
	toUpperCaseString(s);
	return s;
}

bool booleanString(std::string source)
{
	toLowerCaseString(source);
	return (source == "yes" || source == "true" || atoi(source.c_str()) > 0);
}

std::string ucfirst(std::string source)
{
	for(uint16_t i = 0; i < (uint16_t)source.length(); ++i)
	{
		if(source[i] != ' ')
		{
			source[i] = upchar(source[i]);
			break;
		}
	}

	return source;
}

std::string ucwords(std::string source)
{
	bool tmp = true;
	for(uint16_t i = 0; i < (uint16_t)source.length(); ++i)
	{
		if(source[i] == ' ')
			tmp = true;
		else if(tmp)
		{
			source[i] = upchar(source[i]);
			tmp = false;
		}
	}

	return source;
}

bool readXMLInteger(xmlNodePtr node, const char* tag, int32_t& value)
{
	char* nodeValue = (char*)xmlGetProp(node, (xmlChar*)tag);
	if(!nodeValue)
		return false;

	value = atoi(nodeValue);
	xmlFree(nodeValue);
	return true;
}

bool readXMLInteger64(xmlNodePtr node, const char* tag, int64_t& value)
{
	char* nodeValue = (char*)xmlGetProp(node, (xmlChar*)tag);
	if(!nodeValue)
		return false;

	value = atoll(nodeValue);
	xmlFree(nodeValue);
	return true;
}

bool readXMLFloat(xmlNodePtr node, const char* tag, float& value)
{
	char* nodeValue = (char*)xmlGetProp(node, (xmlChar*)tag);
	if(!nodeValue)
		return false;

	value = atof(nodeValue);
	xmlFree(nodeValue);
	return true;
}

bool readXMLString(xmlNodePtr node, const char* tag, std::string& value)
{
	char* nodeValue = (char*)xmlGetProp(node, (xmlChar*)tag);
	if(!nodeValue)
		return false;

	if(!utf8ToLatin1(nodeValue, value))
		value = nodeValue;

	xmlFree(nodeValue);
	return true;
}

bool readXMLContentString(xmlNodePtr node, std::string& value)
{
	char* nodeValue = (char*)xmlNodeGetContent(node);
	if(!nodeValue)
		return false;

	if(!utf8ToLatin1(nodeValue, value))
		value = nodeValue;

	xmlFree(nodeValue);
	return true;
}

bool parseXMLContentString(xmlNodePtr node, std::string& value)
{
	bool result = false;
	std::string compareValue;
	while(node)
	{
		if(xmlStrcmp(node->name, (const xmlChar*)"text") && node->type != XML_CDATA_SECTION_NODE)
		{
			node = node->next;
			continue;
		}

		if(!readXMLContentString(node, compareValue))
		{
			node = node->next;
			continue;
		}

		trim_left(compareValue, "\r");
		trim_left(compareValue, "\n");
		trim_left(compareValue, " ");
		if(compareValue.length() > value.length())
		{
			value = compareValue;
			if(!result)
				result = true;
		}

		node = node->next;
	}

	return result;
}

std::string getLastXMLError()
{
	std::ostringstream ss;
	xmlErrorPtr lastError = xmlGetLastError();
	if(lastError->line)
		ss << "Line: " << lastError->line << ", ";

	ss << "Info: " << lastError->message << std::endl;
	return ss.str();
}

bool utf8ToLatin1(char* inText, std::string& outText)
{
	outText = "";
	if(!inText)
		return false;

	int32_t inLen = strlen(inText);
	if(!inLen)
		return false;

	int32_t outLen = inLen << 1;
	uint8_t* outBuf = new uint8_t[outLen];

	int32_t res = UTF8Toisolat1(outBuf, &outLen, (uint8_t*)inText, &inLen);
	if(res < 0)
	{
		delete[] outBuf;
		return false;
	}

	outBuf[outLen] = '\0';
	outText = (char*)outBuf;

	delete[] outBuf;
	return true;
}

bool latin1ToUtf8(char* inText, std::string& outText)
{
	outText = "";
	if(!inText)
		return false;

	int32_t inLen = strlen(inText);
	if(!inLen)
		return false;

	int32_t outLen = inLen << 1;
	uint8_t* outBuf = new uint8_t[outLen];

	int32_t res = isolat1ToUTF8(outBuf, &outLen, (uint8_t*)inText, &inLen);
	if(res < 0)
	{
		delete[] outBuf;
		return false;
	}

	outBuf[outLen] = '\0';
	outText = (char*)outBuf;

	delete[] outBuf;
	return true;
}

StringVec explodeString(const std::string& string, const std::string& separator, bool trim/* = true*/, uint16_t limit/* = 0*/)
{
	StringVec returnVector;
	size_t start = 0, end = 0;

	uint16_t i = 1;
	while((end = string.find(separator, start)) != std::string::npos)
	{
		std::string t = string.substr(start, end - start);
		if(trim)
			trimString(t);

		returnVector.push_back(t);
		start = end + separator.size();

		++i;
		if(limit > 0 && i > limit)
			break;
	}

	returnVector.push_back(string.substr(start));
	return returnVector;
}

IntegerVec vectorAtoi(StringVec stringVector)
{
	IntegerVec returnVector;
	for(StringVec::iterator it = stringVector.begin(); it != stringVector.end(); ++it)
	{
		int32_t number = atoi((*it).c_str());
		if(number || (*it) == "0")
			returnVector.push_back(number);
	}

	return returnVector;
}

bool hasBitSet(uint32_t flag, uint32_t flags)
{
	return ((flags & flag) == flag);
}

#if !defined(_MSC_VER) || _MSC_VER < 1800
double round(double v)
{
	if(v >= 0.0)
		return std::floor(v + 0.5);
	else
		return std::ceil(v - 0.5);
}
#endif

uint32_t rand24b()
{
	return ((rand() << 12) ^ rand()) & 0xFFFFFF;
}

std::mt19937& getRandomGenerator()
{
	static std::random_device rd;
	static std::mt19937 generator(rd());
	return generator;
}

int32_t normal_random(int32_t minNumber, int32_t maxNumber)
{
	static std::normal_distribution<float> normalRand(0.45f, 0.22f);

	if (minNumber == maxNumber) {
		return minNumber;
	}
	else if (minNumber > maxNumber) {
		std::swap(minNumber, maxNumber);
	}

	int32_t increment;
	const int32_t diff = maxNumber - minNumber;
	const float v = normalRand(getRandomGenerator());
	if (v < 0.0) {
		increment = diff / 2;
	}
	else if (v > 1.0) {
		increment = (diff + 1) / 2;
	}
	else {
		increment = round(v * diff);
	}
	return minNumber + increment;
}

int32_t uniform_random(int32_t minNumber, int32_t maxNumber)
{
	static std::uniform_int_distribution<int32_t> uniformRand;
	if (minNumber == maxNumber) {
		return minNumber;
	} else if (minNumber > maxNumber) {
		std::swap(minNumber, maxNumber);
	}
	return uniformRand(getRandomGenerator(), std::uniform_int_distribution<int32_t>::param_type(minNumber, maxNumber));
}

int32_t random_range(int32_t lowestNumber, int32_t highestNumber, DistributionType_t type /*= DISTRO_UNIFORM*/)
{
	switch(type)
	{
		case DISTRO_UNIFORM:
			return uniform_random(lowestNumber, highestNumber);
		case DISTRO_NORMAL:
			return normal_random(lowestNumber, highestNumber);
		default:
			break;
	}

	const float randMax = 16777216;
	return (lowestNumber + int32_t(float(highestNumber - lowestNumber) * float(1.f - sqrt((1.f * rand24b()) / randMax))));
}

char upchar(char character)
{
	if((character >= 97 && character <= 122) || (character <= -1 && character >= -32))
		character -= 32;

	return character;
}

bool isNumber(char character)
{
	return (character >= 48 && character <= 57);
}

bool isLowercaseLetter(char character)
{
	return (character >= 97 && character <= 122);
}

bool isUppercaseLetter(char character)
{
	return (character >= 65 && character <= 90);
}

bool isPasswordCharacter(char character)
{
	return ((character >= 33 && character <= 47) || (character >= 58 && character <= 64) || (character >= 91 && character <= 96) || (character >= 123 && character <= 126));
}

bool isValidAccountName(std::string text)
{
	toLowerCaseString(text);

	uint32_t textLength = text.length();
	for(uint32_t size = 0; size < textLength; size++)
	{
		if(!isLowercaseLetter(text[size]) && !isNumber(text[size]))
			return false;
	}

	return true;
}

bool isValidPassword(std::string text)
{
	toLowerCaseString(text);

	uint32_t textLength = text.length();
	for(uint32_t size = 0; size < textLength; size++)
	{
		if(!isLowercaseLetter(text[size]) && !isNumber(text[size]) && !isPasswordCharacter(text[size]))
			return false;
	}

	return true;
}

bool isValidName(std::string text, bool forceUppercaseOnFirstLetter/* = true*/)
{
	uint32_t textLength = text.length(), lenBeforeSpace = 1, lenBeforeQuote = 1, lenBeforeDash = 1, repeatedCharacter = 0;
	char lastChar = 32;
	if(forceUppercaseOnFirstLetter)
	{
		if(!isUppercaseLetter(text[0]))
			return false;
	}
	else if(!isLowercaseLetter(text[0]) && !isUppercaseLetter(text[0]))
		return false;

	for(uint32_t size = 1; size < textLength; size++)
	{
		if(text[size] != 32)
		{
			lenBeforeSpace++;
			if(text[size] != 39)
				lenBeforeQuote++;
			else
			{
				if(lenBeforeQuote <= 1 || size == textLength - 1 || text[size + 1] == 32)
					return false;

				lenBeforeQuote = 0;
			}

			if(text[size] != 45)
				lenBeforeDash++;
			else
			{
				if(lenBeforeDash <= 1 || size == textLength - 1 || text[size + 1] == 32)
					return false;

				lenBeforeDash = 0;
			}

			if(text[size] == lastChar)
			{
				repeatedCharacter++;
				if(repeatedCharacter > 2)
					return false;
			}
			else
				repeatedCharacter = 0;

			lastChar = text[size];
		}
		else
		{
			if(lenBeforeSpace <= 1 || size == textLength - 1 || text[size + 1] == 32)
				return false;

			lenBeforeSpace = lenBeforeQuote = lenBeforeDash = 0;
		}

		if(!(isLowercaseLetter(text[size]) || text[size] == 32 || text[size] == 39 || text[size] == 45
			|| (isUppercaseLetter(text[size]) && text[size - 1] == 32)))
			return false;
	}

	return true;
}

bool isNumbers(std::string text)
{
	uint32_t textLength = text.length();
	for(uint32_t size = 0; size < textLength; size++)
	{
		if(!isNumber(text[size]))
			return false;
	}

	return true;
}

bool checkText(std::string text, std::string str)
{
	trimString(text);
	return asLowerCaseString(text) == str;
}

std::string generateRecoveryKey(int32_t fieldCount, int32_t fieldLenght, bool mixCase/* = false*/)
{
	std::ostringstream key;
	int32_t i = 0, j = 0, lastNumber = 99, number = 0;

	char character = 0, lastCharacter = 0;
	bool madeNumber = false, madeCharacter = false;
	do
	{
		do
		{
			madeNumber = madeCharacter = false;
			if((mixCase && !random_range(0, 2)) || (!mixCase && !random_range(0, 1)))
			{
				number = random_range(2, 9);
				if(number != lastNumber)
				{
					key << number;
					lastNumber = number;
					madeNumber = true;
				}
			}
			else
			{
				if(mixCase && !random_range(0, 1))
					character = (char)random_range(97, 122);
				else
					character = (char)random_range(65, 90);

				if(character != lastCharacter)
				{
					key << character;
					lastCharacter = character;
					madeCharacter = true;
				}
			}
		}
		while((!madeCharacter && !madeNumber) ? true : (++j && j < fieldLenght));
		lastCharacter = character = number = j = 0;

		lastNumber = 99;
		if(i < fieldCount - 1)
			key << "-";
	}
	while(++i && i < fieldCount);
	return key.str();
}

std::string trimString(std::string& str)
{
	str.erase(str.find_last_not_of(" ") + 1);
	return str.erase(0, str.find_first_not_of(" "));
}

std::string parseParams(tokenizer::iterator &it, tokenizer::iterator end)
{
	if(it == end)
		return "";

	std::string tmp = (*it);
	++it;
	if(tmp[0] == '"')
	{
		tmp.erase(0, 1);
		while(it != end && tmp[tmp.length() - 1] != '"')
		{
			tmp += " " + (*it);
			++it;
		}

		if(tmp.length() > 0 && tmp[tmp.length() - 1] == '"')
			tmp.erase(tmp.length() - 1);
	}

	return tmp;
}

std::string formatDate(time_t _time/* = 0*/)
{
	if(!_time)
		_time = time(NULL);

	const tm* tms = localtime(&_time);
	std::ostringstream s;
	if(tms)
		s << tms->tm_mday << "/" << (tms->tm_mon + 1) << "/" << (tms->tm_year + 1900) << " " << tms->tm_hour << ":" << tms->tm_min << ":" << tms->tm_sec;
	else
		s << "UNIX Time: " << (int32_t)_time;

	return s.str();
}

std::string formatDateEx(time_t _time/* = 0*/, std::string format/* = "%d %b %Y, %H:%M:%S"*/)
{
	if(!_time)
		_time = time(NULL);

	const tm* tms = localtime(&_time);
	char buffer[100];
	if(tms)
		strftime(buffer, 25, format.c_str(), tms);
	else
		sprintf(buffer, "UNIX Time: %d", (int32_t)_time);

	return buffer;
}

std::string formatTime(time_t _time/* = 0*/, bool ms/* = false*/)
{
	using namespace std::chrono;

	auto now = system_clock::now();
	auto millisec = duration_cast<milliseconds>(now.time_since_epoch()) % 1000;
	auto timer = system_clock::to_time_t(now);

	std::tm bt = *std::localtime(&timer);
	std::ostringstream oss;

	oss << std::put_time(&bt, "%H:%M:%S"); // HH:MM:SS
	oss << '.' << std::setfill('0') << std::setw(3) << millisec.count();

	return oss.str();
}

std::string convertIPAddress(uint32_t ip)
{
	char buffer[17];
	sprintf(buffer, "%d.%d.%d.%d", ip & 0xFF, (ip >> 8) & 0xFF, (ip >> 16) & 0xFF, (ip >> 24));
	return buffer;
}

Skulls_t getSkulls(std::string strValue)
{
	std::string tmpStrValue = asLowerCaseString(strValue);
	if(tmpStrValue == "orange" || tmpStrValue == "6")
		return SKULL_ORANGE;

	if(tmpStrValue == "black" || tmpStrValue == "5")
		return SKULL_BLACK;

	if(tmpStrValue == "red" || tmpStrValue == "4")
		return SKULL_RED;

	if(tmpStrValue == "white" || tmpStrValue == "3")
		return SKULL_WHITE;

	if(tmpStrValue == "green" || tmpStrValue == "2")
		return SKULL_GREEN;

	if(tmpStrValue == "yellow" || tmpStrValue == "1")
		return SKULL_YELLOW;

	return SKULL_NONE;
}

PartyShields_t getShields(std::string strValue)
{
	std::string tmpStrValue = asLowerCaseString(strValue);
	if(tmpStrValue == "gray" || tmpStrValue == "11")
		return SHIELD_GRAY;

	if(tmpStrValue == "whitenoshareoff" || tmpStrValue == "10")
		return SHIELD_YELLOW_NOSHAREDEXP;

	if(tmpStrValue == "blueshareoff" || tmpStrValue == "9")
		return SHIELD_BLUE_NOSHAREDEXP;

	if(tmpStrValue == "yellowshareblink" || tmpStrValue == "8")
		return SHIELD_YELLOW_NOSHAREDEXP_BLINK;

	if(tmpStrValue == "blueshareblink" || tmpStrValue == "7")
		return SHIELD_BLUE_NOSHAREDEXP_BLINK;

	if(tmpStrValue == "yellowshareon" || tmpStrValue == "6")
		return SHIELD_YELLOW_SHAREDEXP;

	if(tmpStrValue == "blueshareon" || tmpStrValue == "5")
		return SHIELD_BLUE_SHAREDEXP;

	if(tmpStrValue == "yellow" || tmpStrValue == "4")
		return SHIELD_YELLOW;

	if(tmpStrValue == "blue" || tmpStrValue == "3")
		return SHIELD_BLUE;

	if(tmpStrValue == "whiteyellow" || tmpStrValue == "2")
		return SHIELD_WHITEYELLOW;

	if(tmpStrValue == "whiteblue" || tmpStrValue == "1")
		return SHIELD_WHITEBLUE;

	return SHIELD_NONE;
}

GuildEmblems_t getEmblems(std::string strValue)
{
	std::string tmpStrValue = asLowerCaseString(strValue);
	if(tmpStrValue == "emblemstaff" || tmpStrValue == "6")
		return GUILDEMBLEM_STAFF;

	if(tmpStrValue == "other" || tmpStrValue == "5")
		return GUILDEMBLEM_OTHER;

	if(tmpStrValue == "member" || tmpStrValue == "4")
		return GUILDEMBLEM_MEMBER;

	if(tmpStrValue == "blue" || tmpStrValue == "neutral" || tmpStrValue == "3")
		return GUILDEMBLEM_NEUTRAL;

	if(tmpStrValue == "red" || tmpStrValue == "enemy" || tmpStrValue == "2")
		return GUILDEMBLEM_ENEMY;

	if(tmpStrValue == "green" || tmpStrValue == "ally" || tmpStrValue == "1")
		return GUILDEMBLEM_ALLY;

	return GUILDEMBLEM_NONE;
}

Direction getDirection(std::string string)
{
	if(string == "north" || string == "n" || string == "0")
		return NORTH;

	if(string == "east" || string == "e" || string == "1")
		return EAST;

	if(string == "south" || string == "s" || string == "2")
		return SOUTH;

	if(string == "west" || string == "w" || string == "3")
		return WEST;

	if(string == "southwest" || string == "south west" || string == "south-west" || string == "sw" || string == "4")
		return SOUTHWEST;

	if(string == "southeast" || string == "south east" || string == "south-east" || string == "se" || string == "5")
		return SOUTHEAST;

	if(string == "northwest" || string == "north west" || string == "north-west" || string == "nw" || string == "6")
		return NORTHWEST;

	if(string == "northeast" || string == "north east" || string == "north-east" || string == "ne" || string == "7")
		return NORTHEAST;

	return SOUTH;
}

Direction getDirectionTo(Position pos1, Position pos2, bool extended/* = true*/)
{
	Direction direction = NORTH;
	if(pos1.x > pos2.x)
	{
		direction = WEST;
		if(extended)
		{
			if(pos1.y > pos2.y)
				direction = NORTHWEST;
			else if(pos1.y < pos2.y)
				direction = SOUTHWEST;
		}
	}
	else if(pos1.x < pos2.x)
	{
		direction = EAST;
		if(extended)
		{
			if(pos1.y > pos2.y)
				direction = NORTHEAST;
			else if(pos1.y < pos2.y)
				direction = SOUTHEAST;
		}
	}
	else
	{
		if(pos1.y > pos2.y)
			direction = NORTH;
		else if(pos1.y < pos2.y)
			direction = SOUTH;
	}

	return direction;
}

Direction getReverseDirection(Direction dir)
{
	switch(dir)
	{
		case NORTH:
			return SOUTH;
		case SOUTH:
			return NORTH;
		case WEST:
			return EAST;
		case EAST:
			return WEST;
		case SOUTHWEST:
			return NORTHEAST;
		case NORTHWEST:
			return SOUTHEAST;
		case NORTHEAST:
			return SOUTHWEST;
		case SOUTHEAST:
			return NORTHWEST;
		default:
			break;
	}

	return SOUTH;
}

Position getNextPosition(Direction direction, Position pos)
{
	switch(direction)
	{
		case NORTH:
			pos.y--;
			break;
		case SOUTH:
			pos.y++;
			break;
		case WEST:
			pos.x--;
			break;
		case EAST:
			pos.x++;
			break;
		case SOUTHWEST:
			pos.x--;
			pos.y++;
			break;
		case NORTHWEST:
			pos.x--;
			pos.y--;
			break;
		case SOUTHEAST:
			pos.x++;
			pos.y++;
			break;
		case NORTHEAST:
			pos.x++;
			pos.y--;
			break;
		default:
			break;
	}

	return pos;
}

struct AmmoTypeNames
{
	const char* name;
	Ammo_t ammoType;
};

struct MagicEffectNames
{
	const char* name;
	MagicEffect_t magicEffect;
};

struct ShootTypeNames
{
	const char* name;
	ShootEffect_t shootType;
};

struct CombatTypeNames
{
	const char* name;
	CombatType_t combatType;
};

struct ConditionTypeNames
{
	const char* name;
	ConditionType_t conditionType;
};

struct AmmoActionNames
{
	const char* name;
	AmmoAction_t ammoAction;
};

struct FluidTypeNames
{
	const char* name;
	FluidTypes_t fluidType;
};

struct SkillIdNames
{
	const char* name;
	skills_t skillId;
};

struct WeaponTypeNames
{
	const char* name;
	WeaponType_t weaponType;
};

MagicEffectNames magicEffectNames[] =
{
	{"redspark", MAGIC_EFFECT_DRAW_BLOOD},
	{"bluebubble", MAGIC_EFFECT_LOSE_ENERGY},
	{"poff", MAGIC_EFFECT_POFF},
	{"yellowspark", MAGIC_EFFECT_BLOCKHIT},
	{"explosionarea", MAGIC_EFFECT_EXPLOSION_AREA},
	{"explosion", MAGIC_EFFECT_EXPLOSION_DAMAGE},
	{"firearea", MAGIC_EFFECT_FIRE_AREA},
	{"yellowbubble", MAGIC_EFFECT_YELLOW_RINGS},
	{"greenbubble", MAGIC_EFFECT_POISON_RINGS},
	{"blackspark", MAGIC_EFFECT_HIT_AREA},
	{"teleport", MAGIC_EFFECT_TELEPORT},
	{"energy", MAGIC_EFFECT_ENERGY_DAMAGE},
	{"blueshimmer", MAGIC_EFFECT_WRAPS_BLUE},
	{"redshimmer", MAGIC_EFFECT_WRAPS_RED},
	{"greenshimmer", MAGIC_EFFECT_WRAPS_GREEN},
	{"fire", MAGIC_EFFECT_HITBY_FIRE},
	{"greenspark", MAGIC_EFFECT_POISON},
	{"mortarea", MAGIC_EFFECT_MORT_AREA},
	{"greennote", MAGIC_EFFECT_SOUND_GREEN},
	{"rednote", MAGIC_EFFECT_SOUND_RED},
	{"poison", MAGIC_EFFECT_POISON_AREA},
	{"yellownote", MAGIC_EFFECT_SOUND_YELLOW},
	{"purplenote", MAGIC_EFFECT_SOUND_PURPLE},
	{"bluenote", MAGIC_EFFECT_SOUND_BLUE},
	{"whitenote", MAGIC_EFFECT_SOUND_WHITE},
	{"bubbles", MAGIC_EFFECT_BUBBLES},
	{"dice", MAGIC_EFFECT_CRAPS},
	{"giftwraps", MAGIC_EFFECT_GIFT_WRAPS},
	{"yellowfirework", MAGIC_EFFECT_FIREWORK_YELLOW},
	{"redfirework", MAGIC_EFFECT_FIREWORK_RED},
	{"bluefirework", MAGIC_EFFECT_FIREWORK_BLUE},
	{"stun", MAGIC_EFFECT_STUN},
	{"sleep", MAGIC_EFFECT_SLEEP},
	{"watercreature", MAGIC_EFFECT_WATERCREATURE},
	{"groundshaker", MAGIC_EFFECT_GROUNDSHAKER},
	{"hearts", MAGIC_EFFECT_HEARTS},
	{"fireattack", MAGIC_EFFECT_FIREATTACK},
	{"energyarea", MAGIC_EFFECT_ENERGY_AREA},
	{"smallclouds", MAGIC_EFFECT_SMALLCLOUDS},
	{"holydamage", MAGIC_EFFECT_HOLYDAMAGE},
	{"bigclouds", MAGIC_EFFECT_BIGCLOUDS},
	{"icearea", MAGIC_EFFECT_ICEAREA},
	{"icetornado", MAGIC_EFFECT_ICETORNADO},
	{"iceattack", MAGIC_EFFECT_ICEATTACK},
	{"stones", MAGIC_EFFECT_STONES},
	{"smallplants", MAGIC_EFFECT_SMALLPLANTS},
	{"carniphila", MAGIC_EFFECT_CARNIPHILA},
	{"purpleenergy", MAGIC_EFFECT_PURPLEENERGY},
	{"yellowenergy", MAGIC_EFFECT_YELLOWENERGY},
	{"holyarea", MAGIC_EFFECT_HOLYAREA},
	{"bigplants", MAGIC_EFFECT_BIGPLANTS},
	{"cake", MAGIC_EFFECT_CAKE},
	{"giantice", MAGIC_EFFECT_GIANTICE},
	{"watersplash", MAGIC_EFFECT_WATERSPLASH},
	{"plantattack", MAGIC_EFFECT_PLANTATTACK},
	{"tutorialarrow", MAGIC_EFFECT_TUTORIALARROW},
	{"tutorialsquare", MAGIC_EFFECT_TUTORIALSQUARE},
	{"mirrorhorizontal", MAGIC_EFFECT_MIRRORHORIZONTAL},
	{"mirrorvertical", MAGIC_EFFECT_MIRRORVERTICAL},
	{"skullhorizontal", MAGIC_EFFECT_SKULLHORIZONTAL},
	{"skullvertical", MAGIC_EFFECT_SKULLVERTICAL},
	{"assassin", MAGIC_EFFECT_ASSASSIN},
	{"stepshorizontal", MAGIC_EFFECT_STEPSHORIZONTAL},
	{"bloodysteps", MAGIC_EFFECT_BLOODYSTEPS},
	{"stepsvertical", MAGIC_EFFECT_STEPSVERTICAL},
	{"yalaharighost", MAGIC_EFFECT_YALAHARIGHOST},
	{"bats", MAGIC_EFFECT_BATS},
	{"smoke", MAGIC_EFFECT_SMOKE},
	{"insects", MAGIC_EFFECT_INSECTS},
	{"dragonhead", MAGIC_EFFECT_DRAGONHEAD},
	{"orcshaman", MAGIC_EFFECT_ORCSHAMAN},
	{"orcshaman_fire", MAGIC_EFFECT_ORCSHAMAN_FIRE},
	{"thunder", MAGIC_EFFECT_THUNDER},
	{"ferumbras", MAGIC_EFFECT_FERUMBRAS},
	{"confetti_horizontal", MAGIC_EFFECT_CONFETTI_HORIZONTAL},
	{"confetti_vertical", MAGIC_EFFECT_CONFETTI_VERTICAL},
	{"flowers", MAGIC_EFFECT_FLOWERS},
	{"dollars_sign", MAGIC_EFFECT_DOLLARS_SIGN},
	{"soul", MAGIC_EFFECT_SOUL},
	{"energy_teleport", MAGIC_EFFECT_ENERGY_TELEPORT},
	{"sky_thunder", MAGIC_EFFECT_SKY_THUNDER},
	{"dodge", MAGIC_EFFECT_DODGE},
	{"grim_reaper", MAGIC_EFFECT_GRIM_REAPER},
	{"dodge_2", MAGIC_EFFECT_DODGE_2},
	{"blacksmoke", MAGIC_EFFECT_BLACKSMOKE},
	{"redsmoke", MAGIC_EFFECT_REDSMOKE},
	{"yellowsmoke", MAGIC_EFFECT_YELLOWSMOKE},
	{"greensmoke", MAGIC_EFFECT_GREENSMOKE},
	{"purplesmoke", MAGIC_EFFECT_PURPLESMOKE},
	{"ragiaz_bonecapsule", MAGIC_EFFECT_RAGIAZ_BONECAPSULE},
	{"criticalhit", MAGIC_EFFECT_CRITICALHIT},
	{"bluechain", MAGIC_EFFECT_BLUECHAIN},
	{"orangechain", MAGIC_EFFECT_ORANGECHAIN},
	{"greenchain", MAGIC_EFFECT_GREENCHAIN},
	{"purplechain", MAGIC_EFFECT_PURPLECHAIN},
	{"greychain", MAGIC_EFFECT_GREYCHAIN},
	{"yellowchain", MAGIC_EFFECT_YELLOWCHAIN},
	{"yellowsparkles", MAGIC_EFFECT_YELLOWSPARKLES},
	{"faexplosion", MAGIC_EFFECT_FAEEXPLOSION},
	{"blueghost", MAGIC_EFFECT_BLUEGHOST},
	{"pinkspark", MAGIC_EFFECT_PINKSPARK},
	{"firework_green", MAGIC_EFFECT_FIREWORK_GREEN},
	{"firework_orange", MAGIC_EFFECT_FIREWORK_ORANGE},
	{"firework_purple", MAGIC_EFFECT_FIREWORK_PURPLE},
	{"firework_turquoise", MAGIC_EFFECT_FIREWORK_TURQUOISE},
	{"thecube", MAGIC_EFFECT_THECUBE},
	{"drawink", MAGIC_EFFECT_DRAWINK},
	{"ghostsmoke", MAGIC_EFFECT_GHOSTSMOKE},
	{"floatingblock", MAGIC_EFFECT_FLOATINGBLOCK},
	{"rooting", MAGIC_EFFECT_ROOTING},
	{"ghotlyscratch", MAGIC_EFFECT_GHOSTLYSCRATCH},
	{"blueteleport", MAGIC_EFFECT_BLUETELEPORT},
	{"orangeteleport", MAGIC_EFFECT_ORANGETELEPORT},
	{"113", MAGIC_EFFECT_113},
	{"114", MAGIC_EFFECT_114},
	{"ghotlybite", MAGIC_EFFECT_GHOSTLYBITE},
	{"bigscratching", MAGIC_EFFECT_BIGSCRATCHING},
	{"slash", MAGIC_EFFECT_SLASH},
	{"bite", MAGIC_EFFECT_BITE},
	{"red_thunder", MAGIC_EFFECT_RED_THUNDER},
	{"orange_tornedo", MAGIC_EFFECT_ORANGE_TORNEDO},
	{"vip_sign", MAGIC_EFFECT_VIP_SIGN},
	{"blue_fire", MAGIC_EFFECT_BLUE_FIRE},
	{"noob", MAGIC_EFFECT_NOOB},
	{"purple_explosion", MAGIC_EFFECT_PURPLE_EXPLOSION},
	{"blue_thunder", MAGIC_EFFECT_BLUE_THUNDER},
	{"green_explosion", MAGIC_EFFECT_GREEN_EXPLOSION},
	{"pink_heart", MAGIC_EFFECT_PINK_HEART},
	{"blue_drop", MAGIC_EFFECT_BLUE_BOMB},
	{"gery_drop", MAGIC_EFFECT_GREY_DROP},
	{"green_bomb", MAGIC_EFFECT_GREEN_BOMB},
	{"orange_explosion", MAGIC_EFFECT_ORANGE_EXPLOSION},
	{"dark_white_explosion", MAGIC_EFFECT_DARK_WHITE_EXPLOSION},
	{"purplebomb", MAGIC_EFFECT_PURPLEBOMB},
	{"green_white_explosion", MAGIC_EFFECT_GREEN_WHITE_EXPLOSION},
	{"blue_skull", MAGIC_EFFECT_BLUE_SKULL},
	{"hidingteleport", MAGIC_EFFECT_HIDINGTELEPORT},
	{"blue_spark", MAGIC_EFFECT_BLUE_SPARK},
	{"yellow_arrow_sign", MAGIC_EFFECT_YELLOW_ARROW_SIGN},
	{"green_drop", MAGIC_EFFECT_GREEN_DROP},
	{"purple_drop", MAGIC_EFFECT_PURPLE_DROP},
	{"red_energy", MAGIC_EFFECT_RED_ENERGY},
	{"142", MAGIC_EFFECT_142},
	{"143", MAGIC_EFFECT_143},
	{"dollars_sign_2", MAGIC_EFFECT_DOLLARS_SIGN_2},
	{"dark_teleport", MAGIC_EFFECT_DARK_TELEPORT},
	{"white_spark", MAGIC_EFFECT_WHITE_SPARK},
	{"spinning_bone", MAGIC_EFFECT_SPINNING_BONE},
	{"hearts_2", MAGIC_EFFECT_HEARTS_2},
	{"green_fountation", MAGIC_EFFECT_GREEN_FOUNTATION},
	{"150", MAGIC_EFFECT_150},
	{"pink_water", MAGIC_EFFECT_PINK_WATER},
	{"red_water", MAGIC_EFFECT_RED_WATER},
	{"green_water", MAGIC_EFFECT_GREEN_WATER},
	{"green_holy", MAGIC_EFFECT_GREEN_HOLY},
	{"purple_holy", MAGIC_EFFECT_PURPLE_HOLY},
	{"156", MAGIC_EFFECT_156},
	{"rainarrow", MAGIC_EFFECT_RAINARROW},
	{"energy_ball", MAGIC_EFFECT_ENERGY_BALL},
	{"energy_ball_spinning", MAGIC_EFFECT_ENERGY_BALL_SPINNING},
	{"spinning_blue_spark", MAGIC_EFFECT_SPINNING_BLUE_SPARK},
	{"spinning_red_spark", MAGIC_EFFECT_SPINNING_RED_SPARK},
	{"spinning_white_spark", MAGIC_EFFECT_SPINNING_WHITE_SPARK},
	{"exfire", MAGIC_EFFECT_EXFIRE},
	{"exfire_blue", MAGIC_EFFECT_EXFIRE_BLUE},
	{"greenspinning", MAGIC_EFFECT_GREEN_SPINNING},
	{"166", MAGIC_EFFECT_166},
	{"167", MAGIC_EFFECT_167},
	{"168", MAGIC_EFFECT_168},
	{"169", MAGIC_EFFECT_169},
	{"170", MAGIC_EFFECT_170},
	{"171", MAGIC_EFFECT_171},
	{"172", MAGIC_EFFECT_172},
	{"173", MAGIC_EFFECT_173},
	{"174", MAGIC_EFFECT_174},
	{"175", MAGIC_EFFECT_175},
	{"176", MAGIC_EFFECT_176},
	{"177", MAGIC_EFFECT_177},
	{"178", MAGIC_EFFECT_178},
	{"179", MAGIC_EFFECT_179},
	{"180", MAGIC_EFFECT_180},
	{"181", MAGIC_EFFECT_181},
	{"182", MAGIC_EFFECT_182},
	{"183", MAGIC_EFFECT_183},
	{"184", MAGIC_EFFECT_184},
	{"185", MAGIC_EFFECT_185},
	{"186", MAGIC_EFFECT_186},
	{"oldenergy", MAGIC_EFFECT_OLDENERGY},
	{"188", MAGIC_EFFECT_188},
	{"189", MAGIC_EFFECT_189},
	{"190", MAGIC_EFFECT_190},
	{"191", MAGIC_EFFECT_191},
	{"192", MAGIC_EFFECT_192},
	{"193", MAGIC_EFFECT_193},
	{"194", MAGIC_EFFECT_194},
	{"195", MAGIC_EFFECT_195},
	{"196", MAGIC_EFFECT_196},
	{"197", MAGIC_EFFECT_197},
	{"198", MAGIC_EFFECT_198},
	{"199", MAGIC_EFFECT_199},
	{"200", MAGIC_EFFECT_200},
	{"201", MAGIC_EFFECT_201},
	{"202", MAGIC_EFFECT_202},
	{"203", MAGIC_EFFECT_203},
	{"purplesd", MAGIC_EFFECT_PURPLESD},
	{"205", MAGIC_EFFECT_205},
	{"206", MAGIC_EFFECT_206},
	{"207", MAGIC_EFFECT_207},
	{"208", MAGIC_EFFECT_208},
	{"209", MAGIC_EFFECT_209},
	{"210", MAGIC_EFFECT_210},
	{"211", MAGIC_EFFECT_211},
	{"212", MAGIC_EFFECT_212},
	{"213", MAGIC_EFFECT_213},
	{"214", MAGIC_EFFECT_214},
	{"215", MAGIC_EFFECT_215},
	{"216", MAGIC_EFFECT_216},
	{"217", MAGIC_EFFECT_217},
	{"218", MAGIC_EFFECT_218},
	{"219", MAGIC_EFFECT_219},
	{"220", MAGIC_EFFECT_220},
	{"221", MAGIC_EFFECT_221},
	{"222", MAGIC_EFFECT_222},
	{"223", MAGIC_EFFECT_223},
	{"224", MAGIC_EFFECT_224},
	{"225", MAGIC_EFFECT_225},
	{"226", MAGIC_EFFECT_226},
	{"227", MAGIC_EFFECT_227},
	{"228", MAGIC_EFFECT_228},
	{"229", MAGIC_EFFECT_229},
	{"230", MAGIC_EFFECT_230},
	{"231", MAGIC_EFFECT_231},
	{"232", MAGIC_EFFECT_232},
	{"233", MAGIC_EFFECT_233},
	{"234", MAGIC_EFFECT_234},
	{"235", MAGIC_EFFECT_235},
	{"236", MAGIC_EFFECT_236},
	{"237", MAGIC_EFFECT_237},
	{"238", MAGIC_EFFECT_238},
	{"oldmasvis", MAGIC_EFFECT_OLDMASVIS},
	{"oldsd", MAGIC_EFFECT_OLDSD},
	{"241", MAGIC_EFFECT_241},
	{"241", MAGIC_EFFECT_241},
    {"242", MAGIC_EFFECT_242},
    {"243", MAGIC_EFFECT_243},
    {"244", MAGIC_EFFECT_244},
    {"245", MAGIC_EFFECT_245},
    {"246", MAGIC_EFFECT_246},
    {"247", MAGIC_EFFECT_247},
    {"248", MAGIC_EFFECT_248},
    {"249", MAGIC_EFFECT_249},
    {"250", MAGIC_EFFECT_250},
    {"251", MAGIC_EFFECT_251},
    {"252", MAGIC_EFFECT_252},
    {"253", MAGIC_EFFECT_253},
    {"254", MAGIC_EFFECT_254},
    {"255", MAGIC_EFFECT_255},
    {"256", MAGIC_EFFECT_256},
    {"257", MAGIC_EFFECT_257},
    {"258", MAGIC_EFFECT_258},
    {"259", MAGIC_EFFECT_259},
    {"260", MAGIC_EFFECT_260},
    {"261", MAGIC_EFFECT_261},
    {"262", MAGIC_EFFECT_262},
    {"263", MAGIC_EFFECT_263},
    {"264", MAGIC_EFFECT_264},
    {"265", MAGIC_EFFECT_265},
    {"266", MAGIC_EFFECT_266},
    {"267", MAGIC_EFFECT_267},
    {"268", MAGIC_EFFECT_268},
    {"269", MAGIC_EFFECT_269},
    {"270", MAGIC_EFFECT_270},
    {"271", MAGIC_EFFECT_271},
    {"272", MAGIC_EFFECT_272},
    {"273", MAGIC_EFFECT_273},
    {"274", MAGIC_EFFECT_274},
    {"275", MAGIC_EFFECT_275},
    {"276", MAGIC_EFFECT_276},
    {"277", MAGIC_EFFECT_277},
    {"278", MAGIC_EFFECT_278},
    {"279", MAGIC_EFFECT_279},
    {"280", MAGIC_EFFECT_280},
    {"281", MAGIC_EFFECT_281},
    {"282", MAGIC_EFFECT_282},
    {"283", MAGIC_EFFECT_283},
    {"284", MAGIC_EFFECT_284},
    {"285", MAGIC_EFFECT_285},
    {"286", MAGIC_EFFECT_286},
    {"287", MAGIC_EFFECT_287},
    {"288", MAGIC_EFFECT_288},
    {"289", MAGIC_EFFECT_289},
    {"290", MAGIC_EFFECT_290},
    {"291", MAGIC_EFFECT_291},
    {"292", MAGIC_EFFECT_292},
    {"293", MAGIC_EFFECT_293},
    {"294", MAGIC_EFFECT_294},
    {"295", MAGIC_EFFECT_295},
    {"296", MAGIC_EFFECT_296},
    {"297", MAGIC_EFFECT_297},
    {"298", MAGIC_EFFECT_298},
    {"299", MAGIC_EFFECT_299},
    {"300", MAGIC_EFFECT_300},
    {"301", MAGIC_EFFECT_301},
    {"302", MAGIC_EFFECT_302},
    {"303", MAGIC_EFFECT_303},
    {"304", MAGIC_EFFECT_304},
    {"305", MAGIC_EFFECT_305},
    {"306", MAGIC_EFFECT_306},
    {"307", MAGIC_EFFECT_307},
    {"308", MAGIC_EFFECT_308},
    {"309", MAGIC_EFFECT_309},
    {"310", MAGIC_EFFECT_310},
    {"311", MAGIC_EFFECT_311},
    {"312", MAGIC_EFFECT_312},
    {"313", MAGIC_EFFECT_313},
    {"314", MAGIC_EFFECT_314},
    {"315", MAGIC_EFFECT_315},
    {"316", MAGIC_EFFECT_316},
    {"317", MAGIC_EFFECT_317},
    {"318", MAGIC_EFFECT_318},
    {"319", MAGIC_EFFECT_319},
    {"320", MAGIC_EFFECT_320},
    {"321", MAGIC_EFFECT_321},
    {"322", MAGIC_EFFECT_322},
    {"323", MAGIC_EFFECT_323},
    {"324", MAGIC_EFFECT_324},
    {"325", MAGIC_EFFECT_325},
    {"326", MAGIC_EFFECT_326},
    {"327", MAGIC_EFFECT_327},
    {"328", MAGIC_EFFECT_328},
    {"329", MAGIC_EFFECT_329},
    {"330", MAGIC_EFFECT_330},
    {"331", MAGIC_EFFECT_331},
    {"332", MAGIC_EFFECT_332},
    {"333", MAGIC_EFFECT_333},
    {"334", MAGIC_EFFECT_334},
    {"335", MAGIC_EFFECT_335},
    {"336", MAGIC_EFFECT_336},
    {"337", MAGIC_EFFECT_337},
    {"338", MAGIC_EFFECT_338},
    {"339", MAGIC_EFFECT_339},
    {"340", MAGIC_EFFECT_340},
    {"341", MAGIC_EFFECT_341},
    {"342", MAGIC_EFFECT_342},
    {"343", MAGIC_EFFECT_343},
    {"344", MAGIC_EFFECT_344},
    {"345", MAGIC_EFFECT_345},
    {"346", MAGIC_EFFECT_346},
    {"347", MAGIC_EFFECT_347},
    {"348", MAGIC_EFFECT_348},
    {"349", MAGIC_EFFECT_349},
    {"350", MAGIC_EFFECT_350},
    {"351", MAGIC_EFFECT_351},
    {"352", MAGIC_EFFECT_352},
    {"353", MAGIC_EFFECT_353},
    {"354", MAGIC_EFFECT_354},
    {"355", MAGIC_EFFECT_355},
    {"356", MAGIC_EFFECT_356},
    {"357", MAGIC_EFFECT_357},
    {"358", MAGIC_EFFECT_358},
    {"359", MAGIC_EFFECT_359},
    {"360", MAGIC_EFFECT_360},
    {"361", MAGIC_EFFECT_361},
    {"362", MAGIC_EFFECT_362},
    {"363", MAGIC_EFFECT_363},
    {"364", MAGIC_EFFECT_364},
    {"365", MAGIC_EFFECT_365},
    {"366", MAGIC_EFFECT_366},
    {"367", MAGIC_EFFECT_367},
    {"368", MAGIC_EFFECT_368},
    {"369", MAGIC_EFFECT_369},
    {"370", MAGIC_EFFECT_370},
    {"371", MAGIC_EFFECT_371},
    {"372", MAGIC_EFFECT_372},
    {"373", MAGIC_EFFECT_373},
    {"374", MAGIC_EFFECT_374},
    {"375", MAGIC_EFFECT_375},
    {"376", MAGIC_EFFECT_376},
    {"377", MAGIC_EFFECT_377},
    {"378", MAGIC_EFFECT_378},
    {"379", MAGIC_EFFECT_379},
    {"380", MAGIC_EFFECT_380},
    {"381", MAGIC_EFFECT_381},
    {"382", MAGIC_EFFECT_382},
    {"383", MAGIC_EFFECT_383},
    {"384", MAGIC_EFFECT_384},
    {"385", MAGIC_EFFECT_385},
    {"386", MAGIC_EFFECT_386},
    {"387", MAGIC_EFFECT_387},
    {"388", MAGIC_EFFECT_388},
    {"389", MAGIC_EFFECT_389},
    {"390", MAGIC_EFFECT_390},
    {"391", MAGIC_EFFECT_391},
    {"392", MAGIC_EFFECT_392},
    {"393", MAGIC_EFFECT_393},
    {"394", MAGIC_EFFECT_394},
    {"395", MAGIC_EFFECT_395},
    {"396", MAGIC_EFFECT_396},
    {"397", MAGIC_EFFECT_397},
    {"398", MAGIC_EFFECT_398},
    {"399", MAGIC_EFFECT_399},
    {"400", MAGIC_EFFECT_400},
    {"401", MAGIC_EFFECT_401},
    {"402", MAGIC_EFFECT_402},
    {"403", MAGIC_EFFECT_403},
    {"404", MAGIC_EFFECT_404},
    {"405", MAGIC_EFFECT_405},
    {"406", MAGIC_EFFECT_406},
    {"407", MAGIC_EFFECT_407},
    {"408", MAGIC_EFFECT_408},
    {"409", MAGIC_EFFECT_409},
    {"410", MAGIC_EFFECT_410},
    {"411", MAGIC_EFFECT_411},
    {"412", MAGIC_EFFECT_412},
    {"413", MAGIC_EFFECT_413},
    {"414", MAGIC_EFFECT_414},
    {"415", MAGIC_EFFECT_415},
    {"416", MAGIC_EFFECT_416},
    {"417", MAGIC_EFFECT_417},
    {"418", MAGIC_EFFECT_418},
    {"419", MAGIC_EFFECT_419},
    {"420", MAGIC_EFFECT_420},
    {"421", MAGIC_EFFECT_421},
    {"422", MAGIC_EFFECT_422},
    {"423", MAGIC_EFFECT_423},
    {"424", MAGIC_EFFECT_424},
    {"425", MAGIC_EFFECT_425},
    {"426", MAGIC_EFFECT_426},
    {"427", MAGIC_EFFECT_427},
    {"428", MAGIC_EFFECT_428},
    {"429", MAGIC_EFFECT_429},
    {"430", MAGIC_EFFECT_430},
    {"431", MAGIC_EFFECT_431},
    {"432", MAGIC_EFFECT_432},
    {"433", MAGIC_EFFECT_433},
    {"434", MAGIC_EFFECT_434},
    {"435", MAGIC_EFFECT_435},
    {"436", MAGIC_EFFECT_436},
    {"437", MAGIC_EFFECT_437},
    {"438", MAGIC_EFFECT_438},
    {"439", MAGIC_EFFECT_439},
    {"440", MAGIC_EFFECT_440},
    {"441", MAGIC_EFFECT_441},
    {"442", MAGIC_EFFECT_442},
    {"443", MAGIC_EFFECT_443},
    {"444", MAGIC_EFFECT_444},
    {"445", MAGIC_EFFECT_445},
    {"446", MAGIC_EFFECT_446},
    {"447", MAGIC_EFFECT_447},
    {"448", MAGIC_EFFECT_448},
    {"449", MAGIC_EFFECT_449},
    {"450", MAGIC_EFFECT_450},
    {"451", MAGIC_EFFECT_451},
    {"452", MAGIC_EFFECT_452},
    {"453", MAGIC_EFFECT_453},
    {"454", MAGIC_EFFECT_454},
    {"455", MAGIC_EFFECT_455},
    {"456", MAGIC_EFFECT_456},
    {"457", MAGIC_EFFECT_457},
    {"458", MAGIC_EFFECT_458},
    {"459", MAGIC_EFFECT_459},
    {"460", MAGIC_EFFECT_460},
    {"461", MAGIC_EFFECT_461},
    {"462", MAGIC_EFFECT_462},
    {"463", MAGIC_EFFECT_463},
    {"464", MAGIC_EFFECT_464},
    {"465", MAGIC_EFFECT_465},
    {"466", MAGIC_EFFECT_466},
    {"467", MAGIC_EFFECT_467},
    {"468", MAGIC_EFFECT_468},
    {"469", MAGIC_EFFECT_469},
    {"470", MAGIC_EFFECT_470},
    {"471", MAGIC_EFFECT_471},
    {"472", MAGIC_EFFECT_472},
    {"473", MAGIC_EFFECT_473},
    {"474", MAGIC_EFFECT_474},
    {"475", MAGIC_EFFECT_475},
    {"476", MAGIC_EFFECT_476},
    {"477", MAGIC_EFFECT_477},
    {"478", MAGIC_EFFECT_478},
    {"479", MAGIC_EFFECT_479},
    {"480", MAGIC_EFFECT_480},
    {"481", MAGIC_EFFECT_481},
    {"482", MAGIC_EFFECT_482},
    {"483", MAGIC_EFFECT_483},
    {"484", MAGIC_EFFECT_484},
    {"485", MAGIC_EFFECT_485},
    {"486", MAGIC_EFFECT_486},
    {"487", MAGIC_EFFECT_487},
    {"488", MAGIC_EFFECT_488},
    {"489", MAGIC_EFFECT_489},
    {"490", MAGIC_EFFECT_490},
    {"491", MAGIC_EFFECT_491},
    {"492", MAGIC_EFFECT_492},
    {"493", MAGIC_EFFECT_493},
    {"494", MAGIC_EFFECT_494},
    {"495", MAGIC_EFFECT_495},
    {"496", MAGIC_EFFECT_496},
    {"497", MAGIC_EFFECT_497},
    {"498", MAGIC_EFFECT_498},
    {"499", MAGIC_EFFECT_499},
    {"500", MAGIC_EFFECT_500},
    {"500", MAGIC_EFFECT_500},
    {"501", MAGIC_EFFECT_501},
    {"502", MAGIC_EFFECT_502},
    {"503", MAGIC_EFFECT_503},
    {"504", MAGIC_EFFECT_504},
    {"505", MAGIC_EFFECT_505},
    {"506", MAGIC_EFFECT_506},
    {"507", MAGIC_EFFECT_507},
    {"508", MAGIC_EFFECT_508},
    {"509", MAGIC_EFFECT_509},
    {"510", MAGIC_EFFECT_510},
    {"511", MAGIC_EFFECT_511},
    {"512", MAGIC_EFFECT_512},
    {"513", MAGIC_EFFECT_513},
    {"514", MAGIC_EFFECT_514},
    {"515", MAGIC_EFFECT_515},
    {"516", MAGIC_EFFECT_516},
    {"517", MAGIC_EFFECT_517},
    {"518", MAGIC_EFFECT_518},
    {"519", MAGIC_EFFECT_519},
    {"520", MAGIC_EFFECT_520},
    {"521", MAGIC_EFFECT_521},
    {"522", MAGIC_EFFECT_522},
    {"523", MAGIC_EFFECT_523},
    {"524", MAGIC_EFFECT_524},
    {"525", MAGIC_EFFECT_525},
    {"526", MAGIC_EFFECT_526},
    {"527", MAGIC_EFFECT_527},
    {"528", MAGIC_EFFECT_528},
    {"529", MAGIC_EFFECT_529},
    {"530", MAGIC_EFFECT_530},
    {"531", MAGIC_EFFECT_531},
    {"532", MAGIC_EFFECT_532},
    {"533", MAGIC_EFFECT_533},
    {"534", MAGIC_EFFECT_534},
    {"535", MAGIC_EFFECT_535},
    {"536", MAGIC_EFFECT_536},
    {"537", MAGIC_EFFECT_537},
    {"538", MAGIC_EFFECT_538},
    {"539", MAGIC_EFFECT_539},
    {"540", MAGIC_EFFECT_540},
    {"541", MAGIC_EFFECT_541},
    {"542", MAGIC_EFFECT_542},
    {"543", MAGIC_EFFECT_543},
    {"544", MAGIC_EFFECT_544},
    {"545", MAGIC_EFFECT_545},
    {"546", MAGIC_EFFECT_546},
    {"547", MAGIC_EFFECT_547},
    {"548", MAGIC_EFFECT_548},
    {"549", MAGIC_EFFECT_549},
    {"550", MAGIC_EFFECT_550},
    {"551", MAGIC_EFFECT_551},
    {"552", MAGIC_EFFECT_552},
    {"553", MAGIC_EFFECT_553},
    {"554", MAGIC_EFFECT_554},
    {"555", MAGIC_EFFECT_555},
    {"556", MAGIC_EFFECT_556},
    {"557", MAGIC_EFFECT_557},
    {"558", MAGIC_EFFECT_558},
    {"559", MAGIC_EFFECT_559},
    {"560", MAGIC_EFFECT_560},
    {"561", MAGIC_EFFECT_561},
    {"562", MAGIC_EFFECT_562},
    {"563", MAGIC_EFFECT_563},
    {"564", MAGIC_EFFECT_564},
    {"565", MAGIC_EFFECT_565},
    {"566", MAGIC_EFFECT_566},
    {"567", MAGIC_EFFECT_567},
    {"568", MAGIC_EFFECT_568},
    {"569", MAGIC_EFFECT_569},
    {"570", MAGIC_EFFECT_570},
    {"571", MAGIC_EFFECT_571},
    {"572", MAGIC_EFFECT_572},
    {"573", MAGIC_EFFECT_573},
    {"574", MAGIC_EFFECT_574},
    {"575", MAGIC_EFFECT_575},
    {"576", MAGIC_EFFECT_576},
    {"577", MAGIC_EFFECT_577},
    {"578", MAGIC_EFFECT_578},
    {"579", MAGIC_EFFECT_579},
    {"580", MAGIC_EFFECT_580},
    {"581", MAGIC_EFFECT_581},
    {"582", MAGIC_EFFECT_582},
    {"583", MAGIC_EFFECT_583},
    {"584", MAGIC_EFFECT_584},
    {"585", MAGIC_EFFECT_585}
};

ShootTypeNames shootTypeNames[] =
{
	{"spear", SHOOT_EFFECT_SPEAR},
	{"bolt", SHOOT_EFFECT_BOLT},
	{"arrow", SHOOT_EFFECT_ARROW},
	{"fire", SHOOT_EFFECT_FIRE},
	{"energy", SHOOT_EFFECT_ENERGY},
	{"poisonarrow", SHOOT_EFFECT_POISONARROW},
	{"burstarrow", SHOOT_EFFECT_BURSTARROW},
	{"throwingstar", SHOOT_EFFECT_THROWINGSTAR},
	{"throwingknife", SHOOT_EFFECT_THROWINGKNIFE},
	{"smallstone", SHOOT_EFFECT_SMALLSTONE},
	{"death", SHOOT_EFFECT_DEATH},
	{"largerock", SHOOT_EFFECT_LARGEROCK},
	{"snowball", SHOOT_EFFECT_SNOWBALL},
	{"powerbolt", SHOOT_EFFECT_POWERBOLT},
	{"poison", SHOOT_EFFECT_POISONFIELD},
	{"infernalbolt", SHOOT_EFFECT_INFERNALBOLT},
	{"huntingspear", SHOOT_EFFECT_HUNTINGSPEAR},
	{"enchantedspear", SHOOT_EFFECT_ENCHANTEDSPEAR},
	{"redstar", SHOOT_EFFECT_REDSTAR},
	{"greenstar", SHOOT_EFFECT_GREENSTAR},
	{"royalspear", SHOOT_EFFECT_ROYALSPEAR},
	{"sniperarrow", SHOOT_EFFECT_SNIPERARROW},
	{"onyxarrow", SHOOT_EFFECT_ONYXARROW},
	{"piercingbolt", SHOOT_EFFECT_PIERCINGBOLT},
	{"whirlwindsword", SHOOT_EFFECT_WHIRLWINDSWORD},
	{"whirlwindaxe", SHOOT_EFFECT_WHIRLWINDAXE},
	{"whirlwindclub", SHOOT_EFFECT_WHIRLWINDCLUB},
	{"etherealspear", SHOOT_EFFECT_ETHEREALSPEAR},
	{"ice", SHOOT_EFFECT_ICE},
	{"earth", SHOOT_EFFECT_EARTH},
	{"holy", SHOOT_EFFECT_HOLY},
	{"suddendeath", SHOOT_EFFECT_SUDDENDEATH},
	{"flasharrow", SHOOT_EFFECT_FLASHARROW},
	{"flammingarrow", SHOOT_EFFECT_FLAMMINGARROW},
	{"flamingarrow", SHOOT_EFFECT_FLAMMINGARROW},
	{"shiverarrow", SHOOT_EFFECT_SHIVERARROW},
	{"energyball", SHOOT_EFFECT_ENERGYBALL},
	{"smallice", SHOOT_EFFECT_SMALLICE},
	{"smallholy", SHOOT_EFFECT_SMALLHOLY},
	{"smallearth", SHOOT_EFFECT_SMALLEARTH},
	{"eartharrow", SHOOT_EFFECT_EARTHARROW},
	{"explosion", SHOOT_EFFECT_EXPLOSION},
	{"cake", SHOOT_EFFECT_CAKE},
	{"exbluearrow", SHOOT_EFFECT_EXBLUEARROW},
	{"tarsalarrow", SHOOT_EFFECT_TARSALARROW},
	{"vortexbolt", SHOOT_EFFECT_VORTEXBOLT},
	{"45", SHOOT_EFFECT_45},
	{"46", SHOOT_EFFECT_46},
	{"prismaticbolt", SHOOT_EFFECT_PRISMATICBOLT},
	{"crystallinearrow", SHOOT_EFFECT_CRYSTALLINEARROW},
	{"drillbolt", SHOOT_EFFECT_DRILLBOLT},
	{"envenomedarrow", SHOOT_EFFECT_ENVENOMEDARROW},
	{"51", SHOOT_EFFECT_51},
	{"gloothspear", SHOOT_EFFECT_GLOOTHSPEAR},
	{"53", SHOOT_EFFECT_53},
	{"leafstar", SHOOT_EFFECT_LEAFSTAR},
	{"diamondarrow", SHOOT_EFFECT_DIAMONDARROW},
	{"spectralbolt", SHOOT_EFFECT_SPECTRALBOLT},
	{"royalstar", SHOOT_EFFECT_ROYALSTAR},
	{"58", SHOOT_EFFECT_58},
	{"59", SHOOT_EFFECT_59},
	{"60", SHOOT_EFFECT_60},
	{"61", SHOOT_EFFECT_61},
	{"62", SHOOT_EFFECT_62},
	{"63", SHOOT_EFFECT_63},
	{"64", SHOOT_EFFECT_64},
	{"65", SHOOT_EFFECT_65},
	{"66", SHOOT_EFFECT_66},
	{"67", SHOOT_EFFECT_67},
	{"68", SHOOT_EFFECT_68},
	{"69", SHOOT_EFFECT_69},
	{"purplesd", SHOOT_EFFECT_PURPLESD},
	{"71", SHOOT_EFFECT_71},
	{"72", SHOOT_EFFECT_72},
	{"73", SHOOT_EFFECT_73},
	{"74", SHOOT_EFFECT_74},
	{"75", SHOOT_EFFECT_75},
	{"76", SHOOT_EFFECT_76},
	{"newbluearrow", SHOOT_EFFECT_NEWBLUEARROW},
	{"78", SHOOT_EFFECT_78},
	{"79", SHOOT_EFFECT_79},
	{"80", SHOOT_EFFECT_80},
	{"81", SHOOT_EFFECT_81},
	{"82", SHOOT_EFFECT_82},
	{"83", SHOOT_EFFECT_83},
	{"84", SHOOT_EFFECT_84},
	{"85", SHOOT_EFFECT_85},
	{"86", SHOOT_EFFECT_86},
	{"87", SHOOT_EFFECT_87},
	{"88", SHOOT_EFFECT_88},
	{"89", SHOOT_EFFECT_89},
	{"90", SHOOT_EFFECT_90},
	{"oldsd", SHOOT_EFFECT_OLDSD},
	{"92", SHOOT_EFFECT_92},
	{"93", SHOOT_EFFECT_93},
	{"94", SHOOT_EFFECT_94},
	{"95", SHOOT_EFFECT_95},
	{"96", SHOOT_EFFECT_96},
	{"97", SHOOT_EFFECT_97},
	{"98", SHOOT_EFFECT_98},
	{"99", SHOOT_EFFECT_99},
	{"100", SHOOT_EFFECT_100},
	{"101", SHOOT_EFFECT_101},
	{"102", SHOOT_EFFECT_102},
	{"103", SHOOT_EFFECT_103},
	{"104", SHOOT_EFFECT_104},
	{"105", SHOOT_EFFECT_105},
	{"106", SHOOT_EFFECT_106},
	{"107", SHOOT_EFFECT_107},
	{"oldpowerbolt", SHOOT_EFFECT_OLDPOWERBOLT},
	{"109", SHOOT_EFFECT_109},
	{"110", SHOOT_EFFECT_110},
	{"111", SHOOT_EFFECT_111},
	{"112", SHOOT_EFFECT_112},
	{"113", SHOOT_EFFECT_113},
	{"114", SHOOT_EFFECT_114},
	{"115", SHOOT_EFFECT_115},
	{"116", SHOOT_EFFECT_116},
	{"117", SHOOT_EFFECT_117},
	{"titan wrath arrow", SHOOT_EFFECT_118},
	{"119", SHOOT_EFFECT_119},
	{"120", SHOOT_EFFECT_120},
	{"121", SHOOT_EFFECT_121},
	{"122", SHOOT_EFFECT_122},
	{"123", SHOOT_EFFECT_123},
	{"124", SHOOT_EFFECT_124},
	{"125", SHOOT_EFFECT_125},
	{"126", SHOOT_EFFECT_126},
	{"127", SHOOT_EFFECT_127},
	{"128", SHOOT_EFFECT_128},
	{"129", SHOOT_EFFECT_129},
	{"130", SHOOT_EFFECT_130},
	{"131", SHOOT_EFFECT_131},
	{"132", SHOOT_EFFECT_132},
	{"133", SHOOT_EFFECT_133},
	{"134", SHOOT_EFFECT_134},
	{"135", SHOOT_EFFECT_135},
	{"136", SHOOT_EFFECT_136},
	{"137", SHOOT_EFFECT_137},
	{"138", SHOOT_EFFECT_138},
	{"139", SHOOT_EFFECT_139},
	{"140", SHOOT_EFFECT_140},
	{"141", SHOOT_EFFECT_141},
	{"142", SHOOT_EFFECT_142},
	{"143", SHOOT_EFFECT_143},
	{"144", SHOOT_EFFECT_144},
	{"145", SHOOT_EFFECT_145},
	{"146", SHOOT_EFFECT_146},
	{"147", SHOOT_EFFECT_147},
	{"148", SHOOT_EFFECT_148},
	{"149", SHOOT_EFFECT_149},
	{"150", SHOOT_EFFECT_150},
	{"151", SHOOT_EFFECT_151},
	{"152", SHOOT_EFFECT_152},
	{"153", SHOOT_EFFECT_153},
	{"154", SHOOT_EFFECT_154},
	{"155", SHOOT_EFFECT_155},
	{"156", SHOOT_EFFECT_156},
	{"157", SHOOT_EFFECT_157},
	{"158", SHOOT_EFFECT_158},
	{"159", SHOOT_EFFECT_159},
	{"160", SHOOT_EFFECT_160},
	{"161", SHOOT_EFFECT_161},
	{"162", SHOOT_EFFECT_162},
	{"163", SHOOT_EFFECT_163},
	{"164", SHOOT_EFFECT_164},
	{"165", SHOOT_EFFECT_165},
	{"166", SHOOT_EFFECT_166},
	{"167", SHOOT_EFFECT_167},
	{"168", SHOOT_EFFECT_168},
	{"169", SHOOT_EFFECT_169},
	{"170", SHOOT_EFFECT_170},
	{"171", SHOOT_EFFECT_171},
	{"172", SHOOT_EFFECT_172},
	{"173", SHOOT_EFFECT_173}


};

CombatTypeNames combatTypeNames[] =
{
	{"physical", COMBAT_PHYSICALDAMAGE},
	{"energy", COMBAT_ENERGYDAMAGE},
	{"earth", COMBAT_EARTHDAMAGE},
	{"fire", COMBAT_FIREDAMAGE},
	{"undefined", COMBAT_UNDEFINEDDAMAGE},
	{"lifedrain", COMBAT_LIFEDRAIN},
	{"life drain", COMBAT_LIFEDRAIN},
	{"manadrain", COMBAT_MANADRAIN},
	{"mana drain", COMBAT_MANADRAIN},
	{"healing", COMBAT_HEALING},
	{"drown", COMBAT_DROWNDAMAGE},
	{"ice", COMBAT_ICEDAMAGE},
	{"holy", COMBAT_HOLYDAMAGE},
	{"death", COMBAT_DEATHDAMAGE}
};

ConditionTypeNames conditionTypeNames[] =
{
	{"haste", 		CONDITION_HASTE},
	{"bleeding",		CONDITION_BLEEDING},
	{"energy",		CONDITION_ENERGY},
	{"earth",		CONDITION_POISON},
	{"poison",		CONDITION_POISON},
	{"fire",		CONDITION_FIRE},
	{"outfit", CONDITION_OUTFIT},
	{"manashield", CONDITION_MANASHIELD},
	{"invisible",		CONDITION_INVISIBLE},
	{"battle",		CONDITION_INFIGHT},
	{"drunk",		CONDITION_DRUNK},
	{"exhaust",		CONDITION_EXHAUST},
	{"regeneration",		CONDITION_REGENERATION},
	{"soul",		CONDITION_SOUL},
	{"freeze",		CONDITION_FREEZING},
	{"drown",		CONDITION_DROWN},
	{"muted",			CONDITION_MUTED},
	{"attributes",		CONDITION_ATTRIBUTES},
	{"dazzle",		CONDITION_DAZZLED},
	{"cursed",		CONDITION_CURSED},
	{"pacified",		CONDITION_PACIFIED},
	{"hunting",		CONDITION_HUNTING},
	{"spellcooldown",		CONDITION_SPELLCOOLDOWN},
	{"fear",		CONDITION_FEAR}	
};

AmmoTypeNames ammoTypeNames[] =
{
	{"spear", AMMO_SPEAR},
	{"arrow", AMMO_ARROW},
	{"poisonarrow", AMMO_ARROW},
	{"burstarrow", AMMO_ARROW},
	{"bolt", AMMO_BOLT},
	{"powerbolt", AMMO_BOLT},
	{"smallstone", AMMO_STONE},
	{"largerock", AMMO_STONE},
	{"throwingstar", AMMO_THROWINGSTAR},
	{"throwingknife", AMMO_THROWINGKNIFE},
	{"snowball", AMMO_SNOWBALL},
	{"huntingspear", AMMO_SPEAR},
	{"royalspear", AMMO_SPEAR},
	{"enchantedspear", AMMO_SPEAR},
	{"sniperarrow", AMMO_ARROW},
	{"onyxarrow", AMMO_ARROW},
	{"piercingbolt", AMMO_BOLT},
	{"infernalbolt", AMMO_BOLT},
	{"flasharrow", AMMO_ARROW},
	{"flammingarrow", AMMO_ARROW},
	{"flamingarrow", AMMO_ARROW},
	{"shiverarrow", AMMO_ARROW},
	{"eartharrow", AMMO_ARROW},
	{"etherealspear", AMMO_SPEAR}
};

AmmoActionNames ammoActionNames[] =
{
	{"move", AMMOACTION_MOVE},
	{"moveback", AMMOACTION_MOVEBACK},
	{"move back", AMMOACTION_MOVEBACK},
	{"removecharge", AMMOACTION_REMOVECHARGE},
	{"remove charge", AMMOACTION_REMOVECHARGE},
	{"removecount", AMMOACTION_REMOVECOUNT},
	{"remove count", AMMOACTION_REMOVECOUNT}
};

FluidTypeNames fluidTypeNames[] =
{
	{"none", FLUID_NONE},
	{"water", FLUID_WATER},
	{"blood", FLUID_BLOOD},
	{"beer", FLUID_BEER},
	{"slime", FLUID_SLIME},
	{"lemonade", FLUID_LEMONADE},
	{"milk", FLUID_MILK},
	{"mana", FLUID_MANA},
	{"life", FLUID_LIFE},
	{"oil", FLUID_OIL},
	{"urine", FLUID_URINE},
	{"coconutmilk", FLUID_COCONUTMILK},
	{"coconut milk", FLUID_COCONUTMILK},
	{"wine", FLUID_WINE},
	{"mud", FLUID_MUD},
	{"fruitjuice", FLUID_FRUITJUICE},
	{"fruit juice", FLUID_FRUITJUICE},
	{"lava", FLUID_LAVA},
	{"rum", FLUID_RUM},
	{"swamp", FLUID_SWAMP},
	{"tea", FLUID_TEA},
	{"mead", FLUID_MEAD}
};

SkillIdNames skillIdNames[] =
{
	{"craft", SKILL_FIST},
	{"wand", SKILL_CLUB},
	{"melee", SKILL_SWORD},
	{"axe", SKILL_AXE},
	{"distance", SKILL_DIST},
	{"dist", SKILL_DIST},
	{"shielding", SKILL_SHIELD},
	{"shield", SKILL_SHIELD},
	{"fishing", SKILL_FISH},
	{"fish", SKILL_FISH},
	{"level", SKILL__LEVEL},
	{"magiclevel", SKILL__MAGLEVEL},
	{"magic level", SKILL__MAGLEVEL},
	{"experience", SKILL__EXPERIENCE}
};

WeaponTypeNames weaponTypeNames[] = {
	{"", WEAPON_NONE},
	{"melee", WEAPON_SWORD},
	{"wand", WEAPON_CLUB},
	{"axe", WEAPON_AXE},
	{"distance", WEAPON_DIST},
	{"shield", WEAPON_SHIELD},
	{"fist", WEAPON_FIST},
	{"wand", WEAPON_WAND},
	{"ammunition", WEAPON_AMMO}
};

MagicEffect_t getMagicEffect(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(magicEffectNames) / sizeof(MagicEffectNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, magicEffectNames[i].name))
			return magicEffectNames[i].magicEffect;
	}

	return MAGIC_EFFECT_UNKNOWN;
}

ShootEffect_t getShootType(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(shootTypeNames) / sizeof(ShootTypeNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, shootTypeNames[i].name))
			return shootTypeNames[i].shootType;
	}

	return SHOOT_EFFECT_UNKNOWN;
}

CombatType_t getCombatType(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(combatTypeNames) / sizeof(CombatTypeNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, combatTypeNames[i].name))
			return combatTypeNames[i].combatType;
	}

	return COMBAT_NONE;
}

ConditionType_t getConditionTypeFromString(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(conditionTypeNames) / sizeof(ConditionTypeNames); ++i)
	{
		if(boost::algorithm::iequals(strValue.c_str(), conditionTypeNames[i].name))
			return conditionTypeNames[i].conditionType;
	}

	return CONDITION_NONE;
}

Ammo_t getAmmoType(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(ammoTypeNames) / sizeof(AmmoTypeNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, ammoTypeNames[i].name))
			return ammoTypeNames[i].ammoType;
	}

	return AMMO_NONE;
}

AmmoAction_t getAmmoAction(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(ammoActionNames) / sizeof(AmmoActionNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, ammoActionNames[i].name))
			return ammoActionNames[i].ammoAction;
	}

	return AMMOACTION_NONE;
}

FluidTypes_t getFluidType(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(fluidTypeNames) / sizeof(FluidTypeNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, fluidTypeNames[i].name))
			return fluidTypeNames[i].fluidType;
	}

	return FLUID_NONE;
}

skills_t getSkillId(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(skillIdNames) / sizeof(SkillIdNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, skillIdNames[i].name))
			return skillIdNames[i].skillId;
	}

	return SKILL_FIST;
}

WeaponType_t getWeaponType(const std::string& strValue)
{
	for(uint32_t i = 0; i < sizeof(weaponTypeNames) / sizeof(WeaponTypeNames); ++i)
	{
		if(boost::algorithm::iequals(strValue, weaponTypeNames[i].name))
			return weaponTypeNames[i].weaponType;
	}

	return WEAPON_NONE;
}

void getCombatDetails(CombatType_t combatType, MagicEffect_t& magicEffect, Color_t& textColor)
{
	switch(combatType)
	{
		case COMBAT_PHYSICALDAMAGE:
		{
			textColor = COLOR_RED;
			magicEffect = MAGIC_EFFECT_DRAW_BLOOD;
			break;
		}

		case COMBAT_ENERGYDAMAGE:
		{
			textColor = COLOR_PURPLE;
			magicEffect = MAGIC_EFFECT_ENERGY_DAMAGE;
			break;
		}

		case COMBAT_EARTHDAMAGE:
		{
			textColor = COLOR_LIGHTGREEN;
			magicEffect = MAGIC_EFFECT_POISON_RINGS;
			break;
		}

		case COMBAT_DROWNDAMAGE:
		{
			textColor = COLOR_LIGHTBLUE;
			magicEffect = MAGIC_EFFECT_LOSE_ENERGY;
			break;
		}

		case COMBAT_FIREDAMAGE:
		{
			textColor = COLOR_ORANGE;
			magicEffect = MAGIC_EFFECT_HITBY_FIRE;
			break;
		}

		case COMBAT_ICEDAMAGE:
		{
			textColor = COLOR_TEAL;
			magicEffect = MAGIC_EFFECT_ICEATTACK;
			break;
		}

		case COMBAT_HOLYDAMAGE:
		{
			textColor = COLOR_YELLOW;
			magicEffect = MAGIC_EFFECT_HOLYDAMAGE;
			break;
		}

		case COMBAT_DEATHDAMAGE:
		{
			textColor = COLOR_DARKRED;
			magicEffect = MAGIC_EFFECT_SMALLCLOUDS;
			break;
		}

		case COMBAT_LIFEDRAIN:
		{
			textColor = COLOR_RED;
			magicEffect = MAGIC_EFFECT_WRAPS_RED;
			break;
		}

		case COMBAT_MANADRAIN:
		{
			textColor = COLOR_BLUE;
			magicEffect = MAGIC_EFFECT_LOSE_ENERGY;
		}

		default:
			break;
	}
}


std::string getCombatName(CombatType_t combatType)
{
	switch(combatType)
	{
		case COMBAT_PHYSICALDAMAGE:
			return "physical";
		case COMBAT_ENERGYDAMAGE:
			return "energy";
		case COMBAT_EARTHDAMAGE:
			return "earth";
		case COMBAT_FIREDAMAGE:
			return "fire";
		case COMBAT_UNDEFINEDDAMAGE:
			return "undefined";
		case COMBAT_LIFEDRAIN:
			return "life drain";
		case COMBAT_MANADRAIN:
			return "mana drain";
		case COMBAT_HEALING:
			return "healing";
		case COMBAT_DROWNDAMAGE:
			return "drown";
		case COMBAT_ICEDAMAGE:
			return "ice";
		case COMBAT_HOLYDAMAGE:
			return "holy";
		case COMBAT_DEATHDAMAGE:
			return "death";
		default:
			break;
	}

	return "unknown";
}

std::string getSkillName(uint16_t skillId, bool suffix/* = true*/)
{
	switch(skillId)
	{
		case SKILL_FIST:
		{
			std::string tmp = "fist";
			if(suffix)
				tmp += " fighting";

			return tmp;
		}
		case SKILL_CLUB:
		{
			std::string tmp = "wand";
			if(suffix)
				tmp += " fighting";

			return tmp;
		}
		case SKILL_SWORD:
		{
			std::string tmp = "melee";
			if(suffix)
				tmp += " fighting";

			return tmp;
		}
		case SKILL_AXE:
		{
			std::string tmp = "axe";
			if(suffix)
				tmp += " fighting";

			return tmp;
		}
		case SKILL_DIST:
		{
			std::string tmp = "distance";
			if(suffix)
				tmp += " fighting";

			return tmp;
		}
		case SKILL_SHIELD:
			return "shielding";
		case SKILL_FISH:
			return "fishing";
		case SKILL__MAGLEVEL:
			return "magic level";
		case SKILL__LEVEL:
			return "level";
		default:
			break;
	}

	return "unknown";
}

std::string getReason(int32_t reasonId)
{
	switch(reasonId)
	{
		case 0:
			return "Offensive Name";
		case 1:
			return "Invalid Name Format";
		case 2:
			return "Unsuitable Name";
		case 3:
			return "Name Inciting Rule Violation";
		case 4:
			return "Offensive Statement";
		case 5:
			return "Spamming";
		case 6:
			return "Illegal Advertising";
		case 7:
			return "Off-Topic Public Statement";
		case 8:
			return "Non-English Public Statement";
		case 9:
			return "Inciting Rule Violation";
		case 10:
			return "Bug Abuse";
		case 11:
			return "Game Weakness Abuse";
		case 12:
			return "Using Unofficial Software to Play";
		case 13:
			return "Hacking";
		case 14:
			return "Multi-Clienting";
		case 15:
			return "Account Trading or Sharing";
		case 16:
			return "Threatening Gamemaster";
		case 17:
			return "Pretending to Have Influence on Rule Enforcement";
		case 18:
			return "False Report to Gamemaster";
		case 19:
			return "Destructive Behaviour";
		case 20:
			return "Excessive Unjustified Player Killing";
		default:
			break;
	}

	return "Unknown Reason";
}

std::string getAction(ViolationAction_t actionId, bool ipBanishment)
{
	std::string action = "Unknown";
	switch(actionId)
	{
		case ACTION_NOTATION:
			action = "Notation";
			break;
		case ACTION_NAMEREPORT:
			action = "Name Report";
			break;
		case ACTION_BANISHMENT:
			action = "Banishment";
			break;
		case ACTION_BANREPORT:
			action = "Name Report + Banishment";
			break;
		case ACTION_BANFINAL:
			action = "Banishment + Final Warning";
			break;
		case ACTION_BANREPORTFINAL:
			action = "Name Report + Banishment + Final Warning";
			break;
		case ACTION_STATEMENT:
			action = "Statement Report";
			break;
		//internal use
		case ACTION_DELETION:
			action = "Deletion";
			break;
		case ACTION_NAMELOCK:
			action = "Name Lock";
			break;
		case ACTION_BANLOCK:
			action = "Name Lock + Banishment";
			break;
		case ACTION_BANLOCKFINAL:
			action = "Name Lock + Banishment + Final Warning";
			break;
		default:
			break;
	}

	if(ipBanishment)
		action += " + IP Banishment";

	return action;
}

std::string getWeaponName(WeaponType_t weaponType)
{
	switch(weaponType)
	{
		case WEAPON_SWORD:
			return "sword";
		case WEAPON_CLUB:
			return "club";
		case WEAPON_AXE:
			return "axe";
		case WEAPON_DIST:
			return "distance";
		case WEAPON_SHIELD:
			return "shield";
		case WEAPON_WAND:
			return "wand";
		case WEAPON_FIST:
			return "fist";
		case WEAPON_AMMO:
			return "ammunition";
		default:
			break;
	}

	return "";
}

std::string parseVocationString(StringVec vocStringVec)
{
	std::string str = "";
	if(!vocStringVec.empty())
	{
		for(StringVec::iterator it = vocStringVec.begin(); it != vocStringVec.end(); ++it)
		{
			if((*it) != vocStringVec.front())
			{
				if((*it) != vocStringVec.back())
					str += ", ";
				else
					str += " and ";
			}

			str += (*it);
			str += "s";
		}
	}

	return str;
}

bool parseVocationNode(xmlNodePtr vocationNode, VocationMap& vocationMap, StringVec& vocStringVec, std::string& errorStr)
{
	if(xmlStrcmp(vocationNode->name,(const xmlChar*)"vocation"))
		return true;

	int32_t vocationId = -1;
	std::string strValue, tmpStrValue;
	if(readXMLString(vocationNode, "name", strValue))
	{
		vocationId = Vocations::getInstance()->getVocationId(strValue);
		if(vocationId != -1)
		{
			vocationMap[vocationId] = true;
			int32_t promotedVocation = Vocations::getInstance()->getPromotedVocation(vocationId);
			if(promotedVocation != -1)
				vocationMap[promotedVocation] = true;
		}
		else
		{
			errorStr = "Wrong vocation name: " + strValue;
			return false;
		}
	}
	else if(readXMLString(vocationNode, "id", strValue))
	{
		IntegerVec intVector;
		if(!parseIntegerVec(strValue, intVector))
		{
			errorStr = "Invalid vocation id - '" + strValue + "'";
			return false;
		}

		size_t size = intVector.size();
		for(size_t i = 0; i < size; ++i)
		{
			Vocation* vocation = Vocations::getInstance()->getVocation(intVector[i]);
			if(vocation && vocation->getName() != "")
			{
				vocationId = vocation->getId();
				strValue = vocation->getName();

				vocationMap[vocationId] = true;
				int32_t promotedVocation = Vocations::getInstance()->getPromotedVocation(vocationId);
				if(promotedVocation != -1)
					vocationMap[promotedVocation] = true;
			}
			else
			{
				std::ostringstream ss;
				ss << "Wrong vocation id: " << intVector[i];

				errorStr = ss.str();
				return false;
			}
		}
	}

	if(vocationId != -1 && (!readXMLString(vocationNode, "showInDescription", tmpStrValue) || booleanString(tmpStrValue)))
		vocStringVec.push_back(asLowerCaseString(strValue));

	return true;
}

bool parseIntegerVec(std::string str, IntegerVec& intVector)
{
	StringVec strVector = explodeString(str, ";");
	IntegerVec tmpIntVector;
	for(StringVec::iterator it = strVector.begin(); it != strVector.end(); ++it)
	{
		tmpIntVector = vectorAtoi(explodeString((*it), "-"));
		
		if (tmpIntVector.size() == 0)
			return false;
		
		if(!tmpIntVector[0] && it->substr(0, 1) != "0")
			continue;

		intVector.push_back(tmpIntVector[0]);
		if(tmpIntVector.size() > 1)
		{
			while(tmpIntVector[0] < tmpIntVector[1])
				intVector.push_back(++tmpIntVector[0]);
		}
	}

	return true;
}

bool fileExists(const std::string& filename)
{
	return boost::filesystem::exists(filename);
}

uint32_t adlerChecksum(uint8_t* data, size_t length)
{
	if(length > NETWORK_MAX_SIZE || !length)
		return 0;

	const uint16_t adler = 65521;
	uint32_t a = 1, b = 0;
	while(length > 0)
	{
		size_t tmp = length > 5552 ? 5552 : length;
		length -= tmp;
		do
		{
			a += *data++;
			b += a;
		}
		while(--tmp);
		a %= adler;
		b %= adler;
	}

	return (b << 16) | a;
}

std::string getFilePath(FileType_t type, std::string name/* = ""*/)
{
	#ifdef __FILESYSTEM_HIERARCHY_STANDARD__
	std::string path = "/var/lib/tfs/";
	#else
	std::string path = g_config.getString(ConfigManager::DATA_DIRECTORY);
	#endif
	switch(type)
	{
		case FILE_TYPE_OTHER:
			path += name;
			break;
		case FILE_TYPE_XML:
			path += "XML/" + name;
			break;
		case FILE_TYPE_LOG:
			#ifndef __FILESYSTEM_HIERARCHY_STANDARD__
			path = g_config.getString(ConfigManager::LOGS_DIRECTORY) + name;
			#else
			path = "/var/log/tfs/" + name;
			#endif
			break;
		case FILE_TYPE_MOD:
		{
			#ifndef __FILESYSTEM_HIERARCHY_STANDARD__
			path = "mods/" + name;
			#else
			path = "/usr/share/tfs/" + name;
			#endif
			break;
		}
		case FILE_TYPE_CONFIG:
		{
			#if defined(__HOMEDIR_CONF__)
			if(fileExists("~/.tfs/" + name))
				path = "~/.tfs/" + name;
			else
			#endif
			#if defined(__FILESYSTEM_HIERARCHY_STANDARD__)
				path = "/etc/tfs/" + name;
			#else
				path = name;
			#endif
			break;
		}
		default:
			std::clog << "> ERROR: Wrong file type!" << std::endl;
			break;
	}
	return path;
}

uint8_t serverFluidToClient(uint8_t serverFluid)
{
	uint8_t size = sizeof(clientToServerFluidMap) / sizeof(int8_t);
	for(uint8_t i = 0; i < size; ++i)
	{
		if(clientToServerFluidMap[i] == serverFluid)
			return i;
	}
	return 0;
}

uint8_t clientFluidToServer(uint8_t clientFluid)
{
	uint8_t size = sizeof(clientToServerFluidMap) / sizeof(int8_t);
	if(clientFluid >= size)
		return 0;

	return clientToServerFluidMap[clientFluid];
}

const char* SKILL[] = {
    "fist", "club", "sword", "axe", "distance", "shielding", "fishing"
};

const char* STATS[] = {
    "maxhealth", "maxmana", "soul", "magic"
};

const char* STAT_PERCENT[] = {
    "maxhealthpercent", "maxmanapercent"
};

const char* MANA_REGEN_GAIN = "managain";
const char* MANA_REGEN_TICK = "manaticks";
const char* HEALTH_REGEN_GAIN = "healthgain";
const char* HEALTH_REGEN_TICK = "healthticks";