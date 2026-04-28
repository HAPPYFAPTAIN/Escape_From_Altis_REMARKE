sleep 4;
if(player getVariable "FIA" == 1) then
{
	[player] joinSilent switchToIndfor;
	[player] join grpnull;
};


FIALeader setVariable ["Condition","player getvariable 'FIA' == 1"];


FIALeader addaction["Abandon the Freedom and Independence Army</t>",
{
	player setVariable ["FIA",0];
	titleText ["<t size='2'>You have abandoned the Freedom and Independence Army.</t>", "PLAIN DOWN", 3, true, true];
	[player] joinSilent switchToBlufor;
	[player] joinSilent grpNull;
	player addRating -10000 - rating player;
	player setCaptive 0;
	player setVariable ["Faction",side player];

},[],1,false,true,"","_this distance _target < 3 and player getVariable 'FIA' == 1"];


[FIALeader, "openerFIA"] call IP_fnc_addConversation;

FIALeader addAction["<img image='HG\UI\Icons\units.paa' size='2'/><t color='#FF0000'>Request a mercenary</t>",{_this call HG_fnc_dialogOnLoadUnits},"HG_MercShopFIA",0,false,false,"",'(alive player) && !dialog && player distance _target < 3 && player getVariable "FIA" == 1'];


FIALeader addaction["Join the Freedom and Independence Army <t color='#fff700'>[Requires Charisma level 2]</t>",
{

	if(player getvariable "CharismaPerk" >= 2 and player getvariable "FIA" == 0 and player getvariable "ACP" == 0 and  player getvariable "ScavsOfAltis" == 0) then
	{
	    player setVariable ["FIA",1];
		[player] joinSilent switchToIndfor;
	    [player] join grpnull;
	    hint format ["%1 has joined the Freedom and Independence Army", name player];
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
	        hint"You do not have enough charisma to join the Freedom and Independence Army.";
	    };
	};
},[],1,false,true,"","_this distance _target < 3 and player getvariable 'FIA' == 0"];
