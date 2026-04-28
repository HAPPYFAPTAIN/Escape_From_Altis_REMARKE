params["_unit"];

_oldXP = _unit getVariable "XP";
_unit setVariable ["XP",_oldXP + 1];

switch (_unit getVariable "XP") do
{
	case 5: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 10: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 15: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 20: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 30: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 40: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 54: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 64: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 71: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 84: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 96: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 114: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 126: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 132: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 143: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 155: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 170: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 186: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 200: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 216: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 230: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 240: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 256: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 270: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 285: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 300: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 318: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 330: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 350: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
	case 370: {[_unit] call fnc_levelUp; [_unit] call fnc_addPerkPoint;};
};