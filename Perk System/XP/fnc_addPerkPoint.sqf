params["_killer"];

_oldCash = _killer getVariable "HG_Cash";
_MoneyGain = _killer getVariable "MoneyGain";

_oldXP = _killer getVariable "XP";
_currentLevel = _killer getVariable "Level";

_oldPerkpoints = _killer getVariable "PerkPoints";
if (_currentLevel % 5 == 0) then
{
    if (_currentLevel % 30 == 0) then {_killer setVariable ["PerkPoints",_oldPerkpoints + 10];}
    else {_killer setVariable ["PerkPoints",_oldPerkpoints + 2];};
}
else
{
    _killer setVariable ["PerkPoints",_oldPerkpoints + 1];
};
