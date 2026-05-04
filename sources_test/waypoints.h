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

#ifndef __WAYPOINTS__
#define __WAYPOINTS__
#include "otsystem.h"

class Waypoint
{
	public:
		Waypoint(const std::string& _name, const Position& _pos, uint32_t _id, uint32_t _level = 0, uint32_t _storage = 0, bool _prem = false):
		name(_name), pos(_pos), id(_id), level(_level), storage(_storage), prem(_prem) {}

		std::string name;
		Position pos;
		uint32_t id;
		uint32_t level;
		uint32_t storage;
		bool prem;
		
		uint32_t getStorage() const {return storage;}
		uint32_t getLevel() const {return level;}
		uint32_t getWpId() const {return id;}
		bool getPrem() const {return prem;}
		Position getPosition() const {return pos;}
};

typedef boost::shared_ptr<Waypoint> WaypointPtr;
typedef std::map<std::string, WaypointPtr> WaypointMap;

class Waypoints
{
	public:
		// Does not require either constructor nor destructor
		inline void addWaypoint(WaypointPtr waypoint);
		WaypointPtr getWaypointByName(const std::string& name) const;
		WaypointPtr getWaypointById(const uint32_t id) const;
		const WaypointMap& getWaypointsMap() const {return waypoints;}

	protected:
		WaypointMap waypoints;
};


inline void Waypoints::addWaypoint(WaypointPtr waypoint)
{
	waypoints[waypoint->name] = waypoint;
}

inline WaypointPtr Waypoints::getWaypointByName(const std::string& name) const
{
	WaypointMap::const_iterator it = waypoints.find(name);
	if(it != waypoints.end())
		return it->second;

	return WaypointPtr();
}

inline WaypointPtr Waypoints::getWaypointById(const uint32_t id) const
{
	for(WaypointMap::const_iterator it = waypoints.begin(); it != waypoints.end(); ++it)
	{				
		//std::clog << "[iteration]" << std::endl;
		if(id == it->second->getWpId())
		{
			//std::clog << "[found]" << std::endl;
			return it->second;
		}
	}
	
	return WaypointPtr();
}
#endif
