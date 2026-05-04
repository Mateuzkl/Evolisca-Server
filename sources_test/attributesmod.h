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

#ifndef __ATTRIBUTES_MOD__
#define __ATTRIBUTES_MOD__

// Holds our conversion arrays that we use to convert the SKILL and STAT enums to 
// the matching attributes.
// 
// Example: CONVERSION::SKILL[SKILL_DIST] returns "skilldist"
struct CONVERSION {
	static const char* SKILL[7];
	static const char* STATS[5];
	static const char* STAT_PERCENT[5];

	static const char* SPEED_REGEN_GAIN;
	static const char* MANA_REGEN_GAIN;
	static const char* MANA_REGEN_TICK;
	static const char* HEALTH_REGEN_GAIN;
	static const char* HEALTH_REGEN_TICK;
};

#endif
