if(player getVariable "PerkPoints" >= 1 and player getVariable "IntimidationPerk" <= 4) then
{
	_oldPerkpoints = player getVariable "PerkPoints";
	player setVariable ["PerkPoints",_oldPerkpoints - 1];
	
	_oldIntimidationPerk = player getVariable "IntimidationPerk";
	player setVariable ["IntimidationPerk",_oldIntimidationPerk + 1];
	
	systemchat format ["Your Marksman is now level %1.",player getVariable "IntimidationPerk"];
	systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
	private _aimCoef = getCustomAimCoef player;
	player setCustomAimCoef _aimCoef - 0.2;
	player setVariable ["PlayerAimCoef",getCustomAimCoef player];
}

else
{
	if(player getVariable "IntimidationPerk" >= 4) then
	{
		hint "You have reached max Marksman level.";
	}
	else
	{
		hint "You do not have enough perk points to level up this perk.";
	};
};