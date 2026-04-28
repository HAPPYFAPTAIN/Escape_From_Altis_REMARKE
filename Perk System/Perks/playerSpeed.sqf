if(player getVariable "PerkPoints" >= 1 and player getVariable "Speed" <= 1.4) then
{
	
	_oldPerkpoints = player getVariable "PerkPoints";
	player setVariable ["PerkPoints",_oldPerkpoints - 1];
	
	_oldSpeedPerk = player getVariable "SpeedPerk";
	player setVariable ["SpeedPerk",_oldSpeedPerk + 1];
	
	_oldSpeed = player getVariable "Speed";
	player setVariable ["Speed",_oldSpeed + 0.1];
	
	systemchat format ["Your speed is now level %1.",player getVariable "SpeedPerk"];
	systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
	
	_playerSpeedSet = player getvariable "Speed";
	player setAnimSpeedCoef _playerSpeedSet;
}
else
{
	if(player getVariable "Speed" >= 1.4) then
	{
		hint "You have reached max speed level.";
	}
	else
	{
		hint "You do not have enough perk points to level up this perk.";
	};
};