if(player getVariable "PerkPoints" >= 1 and player getVariable "StrengthPerk" <= 3) then
{
	_oldStrengthPerk = player getVariable "StrengthPerk";
	player setVariable ["StrengthPerk",_oldStrengthPerk + 1];
	
	_oldPerkpoints = player getVariable "PerkPoints";
	player setVariable ["PerkPoints",_oldPerkpoints - 1];
	
	_olddamageRate = player getVariable "damageRate";
	player setVariable ["damageRate",_olddamageRate + 500];
	
	_oldNormalSleepTime = player getVariable "NormalSleepTime";
	player setVariable ["NormalSleepTime",_oldNormalSleepTime - 10];
	
	systemchat format ["Your strength is now level %1.",player getVariable "StrengthPerk"];
	systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
	 
	if (isClass(configFile >> "CfgPatches" >> "ace_main")) then 
	{ 
		player addEventHandler ["Hit", 
		{
			params ["_unit", "_source", "_damage", "_instigator"];
			if(player getVariable "StrengthPerk" >= 1) then 
			{
				[] spawn
				{
					_oldNormalSleepTime = player getVariable "NormalSleepTime";
					sleep _oldNormalSleepTime;
					[ player ] call ACE_medical_treatment_fnc_fullHealLocal;
				};
			};
		}];
	} 
	else
	{
		player addEventHandler ["Hit", 
		{
			params ["_unit", "_source", "_damage", "_instigator"];
			if(player getVariable "StrengthPerk" >= 1) then 
			{
				[] spawn
				{
				_oldNormalSleepTime = player getVariable "NormalSleepTime";
				sleep _oldNormalSleepTime;
				
					while{getDammage player > 0 and player getVariable "StrengthPerk" >= 1} do
					{
						if(getDammage player == 0) exitWith {};
						_olddamageRate = player getVariable "damageRate";
						_currentDamage = getDammage player;
						_newDamage = _currentDamage - _olddamageRate;
						player setDamage _newDamage;

					};
				};
			};
		
		}];
	};
}

else
{
if(player getVariable "StrengthPerk" >= 3) then
{
hint "You have reached max strength level.";
}
else
{
hint "You do not have enough perk points to level up this perk.";
};
};



