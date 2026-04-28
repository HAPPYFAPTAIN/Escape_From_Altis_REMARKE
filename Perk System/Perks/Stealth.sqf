if(player getVariable "PerkPoints" >= 1 and player getunittrait "camouflageCoef" >= 0.4) then
{

	_oldPerkpoints = player getVariable "PerkPoints";
	player setVariable ["PerkPoints",_oldPerkpoints - 1];
	
	_oldStealthPerk = player getVariable "stealthPerk";
	player setVariable ["stealthPerk",_oldStealthPerk + 1];
	
	
	systemchat format ["Your stealth is now level %1.",player getVariable "stealthPerk"];
	systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
	
	camoMinus = player getunittrait "camouflageCoef";

	player setUnitTrait ["camouflageCoef",camoMinus - 0.2]; 

	audibleMinus = player getunittrait "audibleCoef"; 

	player setUnitTrait ["audibleCoef",audibleMinus - 0.2];
}
else
{
	if(player getunittrait "camouflageCoef" <= 0.4) then
	{
		hint "You have reached max stealth level."; 
	}
	else
	{
		hint "You do not have enough perk points to level up this perk.";
	};
};