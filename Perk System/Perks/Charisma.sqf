if(player getVariable "PerkPoints" >= 1 and player getVariable "CharismaPerk" <= 2) then
{
	_oldCharismaPerk = player getVariable "CharismaPerk";
	player setVariable ["CharismaPerk",_oldCharismaPerk + 1];
	
	_oldPerkpoints = player getVariable "PerkPoints";
	player setVariable ["PerkPoints",_oldPerkpoints - 1];
	
	_oldMoneyGain = player getVariable "MoneyGainKills";
	player setVariable ["MoneyGainKills",_oldMoneyGain + 100];
	
	systemchat format ["Your charisma is now level %1.",player getVariable "CharismaPerk"];
	systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
}

else
{
	if(player getVariable "CharismaPerk" >= 2) then
	{
		hint "You have reached max charisma level.";
	}
	else
	{
		hint "You do not have enough perk points to level up this perk.";
	};
};

//},[],1,false,true,"","_this distance _target < 1.5"];