
if(player getVariable "PerkPoints" >= 1 and player getVariable "SurvivorPerk" <= 5) then
{
	_oldSurvivorPerk = player getVariable "SurvivorPerk";
	player setVariable ["SurvivorPerk",_oldSurvivorPerk + 1];
	
	_oldPerkpoints = player getVariable "PerkPoints";
	player setVariable ["PerkPoints",_oldPerkpoints - 1];
	
	systemchat format ["Your survivor is now level %1.",player getVariable "SurvivorPerk"];
	systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
}

else
{
	if(player getVariable "SurvivorPerk" >= 5) then
	{
		hint "You have reached max survivor level.";
	}
	else
	{
		hint "You do not have enough perk points to level up this perk.";
	};
};