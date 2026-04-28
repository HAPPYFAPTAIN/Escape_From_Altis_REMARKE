addMissionEventHandler ["EntityKilled", {
	params ["_killed", "_killer", "_instigator"];
	if(_killer == _killed) exitWith {};

	_oldCash = _killer getVariable "HG_Cash";
	_MoneyGainKills = _killer getVariable "MoneyGainKills";

	_oldXP = _killer getVariable "XP";
	_oldLevel = _killer getVariable "Level";
	_currentLevel = _oldLevel;

	if (typeOf _killed == "zombie_walker" || typeOf _killed == "zombie_runner" || typeOf _killed == "zombie_bolter") exitWith
	{
		_killer setVariable ["HG_Cash",_oldCash + 10];
	};

	if (!isAgent teamMember _killed && isPlayer _killer) then
	{
		_killer setVariable ["HG_Cash",_oldCash + _MoneyGainKills];
		_killer setVariable ["XP",_oldXP + 1];
	};

	switch (_killer getVariable "XP") do
	{
		case 5: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 10: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 15: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 20: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 30: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 40: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 54: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 64: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 71: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 84: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 96: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 114: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 126: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 132: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 143: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 155: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 170: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 186: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 200: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 216: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 230: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 240: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 256: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 270: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 285: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 300: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 318: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 330: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 350: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
		case 370: {[_killer] call fnc_levelUp; [_killer] call fnc_addPerkPoint;};
	};
}];
