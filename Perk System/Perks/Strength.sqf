if(player getVariable "PerkPoints" >= 1) then
{
	switch (rank player) do
	{
		case "PRIVATE":
		{
			player setRank "CORPORAL";
			private _perkPoints = player getVariable "PerkPoints";
			player setVariable ["PerkPoints",_perkPoints - 1];
			systemchat format ["Your bargener is now level 1."];
			systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
			_oldMoneyGain = player getVariable "MoneyGain";
			player setVariable ["MoneyGain",_oldMoneyGain + 100];
		};
		case "CORPORAL":
		{
			player setRank "SERGEANT";
			private _perkPoints = player getVariable "PerkPoints";
			player setVariable ["PerkPoints",_perkPoints - 1];
			systemchat format ["Your bargener is now level 2."];
			systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
			_oldMoneyGain = player getVariable "MoneyGain";
			player setVariable ["MoneyGain",_oldMoneyGain + 100];
		};
		case "SERGEANT":
		{
			player setRank "LIEUTENANT";
			private _perkPoints = player getVariable "PerkPoints";
			player setVariable ["PerkPoints",_perkPoints - 1];
			systemchat format ["Your bargener is now level 3."];
			systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
			_oldMoneyGain = player getVariable "MoneyGain";
			player setVariable ["MoneyGain",_oldMoneyGain + 100];
		};
		case "LIEUTENANT":
		{
			player setRank "CAPTAIN";
			private _perkPoints = player getVariable "PerkPoints";
			player setVariable ["PerkPoints",_perkPoints - 1];
			systemchat format ["Your bargener is now level 4."];
			systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
			_oldMoneyGain = player getVariable "MoneyGain";
			player setVariable ["MoneyGain",_oldMoneyGain + 100];
		};
		case "CAPTAIN":
		{
			player setRank "MAJOR";
			private _perkPoints = player getVariable "PerkPoints";
			player setVariable ["PerkPoints",_perkPoints - 1];
			systemchat format ["Your bargener is now level 5."];
			systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
			_oldMoneyGain = player getVariable "MoneyGain";
			player setVariable ["MoneyGain",_oldMoneyGain + 100];
		};
		case "MAJOR":
		{
			player setRank "COLONEL";
			private _perkPoints = player getVariable "PerkPoints";
			player setVariable ["PerkPoints",_perkPoints - 1];
			systemchat format ["Your bargener is now level 6."];
			systemchat format ["Perk points remaining, %1.",player getVariable "PerkPoints"];
			_oldMoneyGain = player getVariable "MoneyGain";
			player setVariable ["MoneyGain",_oldMoneyGain + 100];
		};

		default 
		{
			hint "You have reached max bargener level.";
		};
		
	};
}
else
{
	hint "You do not have enough perk points.";
	systemchat format ["Perk points: %1",player getVariable "PerkPoints"];
};


