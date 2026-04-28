sleep 4;
if(player getVariable "ACP" == 1) then
{
	[player] joinSilent switchToOpfor;
	[player] join grpnull;
};


ACPLeader setVariable ["Condition","player getvariable 'ACP' == 1"];


ACPLeader addaction["Abandon the Altian Communist Party</t>",
{
	player setVariable ["ACP",0];
	titleText ["<t size='2'>You have Abandoned the Altian Communist Party.</t>", "PLAIN DOWN", 3, true, true];
	[player] joinSilent switchToBlufor;
	[player] joinSilent grpNull;
	player addRating -10000 - rating player;
	player setCaptive 0;
	player setVariable ["Faction",side player];

},[],1,false,true,"","_this distance _target < 3 and player getVariable 'ACP' == 1"];


[ACPLeader, "openerACP"] call IP_fnc_addConversation;

ACPLeader addAction["<img image='HG\UI\Icons\units.paa' size='2'/><t color='#FF0000'>Request a mercenary</t>",{_this call HG_fnc_dialogOnLoadUnits},"HG_MercShopACP",0,false,false,"",'(alive player) && !dialog && player distance _target < 3 && player getVariable "ACP" == 1'];


ACPLeader addaction["Join the Altian Communist Party <t color='#fff700'>[Requires Charisma level 3]</t>",
{

	if(player getvariable "CharismaPerk" >= 3 and player getvariable "FIA" == 0 and player getvariable "ACP" == 0 and  player getvariable "ScavsOfAltis" == 0) then
	{
	    player setVariable ["ACP",1];
	    hint format ["%1 has joined the Altian Communist Party", name player];
	    [player] joinSilent switchToOpfor;
	    [player] join grpnull;
		player addRating 10 - rating player;
		player setCaptive 0;
		player setVariable ["Faction",side player];
	}
	else
	{
	    if(player getvariable "FIA" == 1 or player getvariable "ACP" == 1 or player getvariable "ScavsOfAltis" == 1) then
	    {
	        hint"You are already in a faction.";
	    };

	    if(player getvariable "CharismaPerk" < 1) then
	    {
	        hint"You do not have enough charisma to join the Altian Communist Party.";
	    };
	};
},[],1,false,true,"","_this distance _target < 3 and player getvariable 'ACP' == 0"];
