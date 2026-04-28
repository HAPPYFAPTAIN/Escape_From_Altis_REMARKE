params["_player"];
{
	if(_x == _player) then
	{
		hint "Saving character...";
		profileNamespace setVariable ["EFA_A_ZombiesKilled",_player getvariable "ZombiesKilled"];
		profileNamespace setVariable ["EFA_A_ScavsOfAltis",_player getvariable "ScavsOfAltis"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_ACP",_player getvariable "ACP"];
		profileNamespace setVariable ["EFA_A_FIA",_player getvariable "FIA"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_Faction",_player getvariable "Faction"];
		profileNamespace setVariable ["EFA_A_MoneyGain", _player getvariable "MoneyGain"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_Speed",_player getvariable "Speed"];
		profileNamespace setVariable ["EFA_A_HG_Cash",_player getvariable "HG_Cash"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_XP",_player getvariable "XP"];
		profileNamespace setVariable ["EFA_A_SpeedPerk",_player getvariable "SpeedPerk"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_PerkPoints",_player getvariable "PerkPoints"];
		profileNamespace setVariable ["EFA_A_stealthPerk",_player getvariable "stealthPerk"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_IntimidationPerk",_player getvariable "IntimidationPerk"];
		profileNamespace setVariable ["EFA_A_SurvivorPerk",_player getvariable "SurvivorPerk"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_CharismaPerk",_player getvariable "CharismaPerk"];
		profileNamespace setVariable ["EFA_A_StrengthPerk",_player getvariable "StrengthPerk"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_damageRate",_player getvariable "damageRate"];
		profileNamespace setVariable ["EFA_A_NormalSleepTime",_player getvariable "NormalSleepTime"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_Loadout",getUnitLoadout _player];
		profileNamespace setVariable ["EFA_A_Level",_player getvariable "Level"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_InsuranceWeapon",_player getvariable "InsuranceWeapon"];
		profileNamespace setVariable ["EFA_A_InsuranceMagazine",_player getvariable "InsuranceMagazine"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_InsuranceHeadgear",_player getvariable "InsuranceHeadgear"];
		profileNamespace setVariable ["EFA_A_InsuranceBackpack",_player getvariable "InsuranceBackpack"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_InsuranceVest",_player getvariable "InsuranceVest"];
		profileNamespace setVariable ["EFA_A_Insurance",_player getvariable "Insurance"];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_Hunger",_player getvariable "Hunger"];
		profileNamespace setVariable ["EFA_A_Thirst",_player getvariable "Thirst"];
		sleep 0.5;
		if(_player getVariable "tasks_completed" > _player getVariable "tasksAmount") then
		{
			profileNamespace setVariable ["EFA_A_tasks_completed",_player getvariable "tasksAmount"];
			_player setVariable ["tasks_completed",_player getVariable "tasksAmount"];
			hint "Debug: Tasks completed is more than tasksAmount while saving";
		}
		else
		{
			profileNamespace setVariable ["EFA_A_tasks_completed",_player getvariable "tasks_completed"];
		};
		profileNamespace setVariable ["EFA_A_Date",date];
		sleep 0.5;
		profileNamespace setVariable ["EFA_A_PlayerAimCoef",_player getvariable "PlayerAimCoef"];
		profileNamespace setVariable ["EFA_A_MoneyGainKills",_player getvariable "MoneyGainKills"];
		sleep 0.5;
		hint "Character saved.";
		if(count allPlayers > 1) then
		{
			saveProfileNamespace;
		};
	};
} foreach allPlayers;