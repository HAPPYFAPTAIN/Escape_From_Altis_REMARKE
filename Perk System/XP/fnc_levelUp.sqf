params["_killer"];

_oldCash = _killer getVariable "HG_Cash";
_MoneyGain = _killer getVariable "MoneyGain";

_oldXP = _killer getVariable "XP";
_oldLevel = _killer getVariable "Level";
_currentLevel = _oldLevel + 1;
_killer setVariable ["Level", _currentlevel];
levelUpText = format ["<t size='2' font='EtelkaNarrowMediumPro'>You have reached level %1!</t>", _currentlevel];
if(count allplayers == 1) then {titleText [levelUpText, "PLAIN DOWN", -3, true, true];};
