sleep 4;
if(player getVariable "ScavsOfAltis" == 1) then
{
	[player] joinSilent switchToBlufor;
	[player] join grpnull;
};


_this setVariable ["Condition","player getvariable 'ScavsOfAltis' == 1"];


_this addaction["Abandon the Scavs Of Altis</t>",
{
	player setVariable ["ScavsOfAltis",0];
	titleText ["<t size='2'>You have abandoned the Scavs Of Altis.</t>", "PLAIN DOWN", 3, true, true];
	[player] joinSilent switchToBlufor;
	[player] joinSilent grpNull;
	player setVariable ["Faction",side player];
    player addRating -10000 - rating player;
    player setCaptive 0;

},[],1,false,true,"","_this distance _target < 3 and player getVariable 'ScavsOfAltis' == 1"];


[_this, "openerSOA"] call IP_fnc_addConversation;

_this addAction["<img image='HG\UI\Icons\units.paa' size='2'/><t color='#FF0000'>Request a mercenary</t>",{_this call HG_fnc_dialogOnLoadUnits},"HG_MercShopScavs",0,false,false,"",'(alive player) && !dialog && player distance _target < 3 && player getVariable "ScavsOfAltis" == 1'];


_this addaction["Join the Scavs Of Altis <t color='#fff700'>[Requires Charisma level 1]</t>", {

if(player getvariable "CharismaPerk" >= 1 and player getvariable "FIA" == 0 and player getvariable "ACP" == 0 and  player getvariable "ScavsOfAltis" == 0) then
{
    player setVariable ["ScavsOfAltis",1];

    hint format ["%1 has joined the Scavs Of Altis", name player];
    [player] joinSilent switchToBlufor;
    [player] join grpnull;
	player setVariable ["Faction",side player];
    player addRating 10 - rating player;
    player setCaptive 0;
}
else
{
    if(player getvariable "FIA" == 1 or player getvariable "ACP" == 1 or player getvariable "ScavsOfAltis" == 1) then
    {
        hint"You are already in a faction.";
    };

    if(player getvariable "CharismaPerk" < 1) then
    {
        hint"You do not have enough charisma to join the Scavs Of Altis.";
    };
};
},[],1,false,true,"","_this distance _target < 3 and player getvariable 'ScavsOfAltis' == 0"];
