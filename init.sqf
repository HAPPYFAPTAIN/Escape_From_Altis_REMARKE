MultiplayerSettings = 5;

0.1 fadeMusic 0;
0.1 fadeSound 0;

Zone = 0;

MultiplayerSettings = 5;
xp = 0;

tts_emission_emissionType = 0;
tts_emission_playerEffect = 0;
tts_emission_aiEffect = 0;
tts_emission_aircraftEffect = 0;
tts_emission_useSirenObject = false;
tts_emission_sirenType = 0;
tts_emission_protectionEquipment = [""];
tts_emission_immuneUnits = ["C_man_p_beggar_F"];
tts_emission_waveSpeed = 565;
tts_emission_showEmissionOnMap = false;
tts_emission_disableRain = true;

aceUnconDisabled = 0;
MaxUnits = 24;

execVM "functions\fn_init.sqf";
execVM "Perk System\fnc_init.sqf";

if (ismultiplayer or isdedicated) then
{
    MultiplayerSettings = 1;
    enableSaving [false, false];
}
else
{
    waitUntil {!isNull player};
    sleep 1;
    endMission "END6";
};

player addEventHandler ["AnimStateChanged", {
    if (_this select 1 == "incapacitated") then {
        player allowDamage false;
        player setPosWorld getPosWorld player;
        player allowDamage true;
    };
}];
KK_fnc_forceRagdoll = {
    if (vehicle player != player) exitWith {};
    private "_rag";
    _rag = "Land_Can_V3_F" createVehicleLocal [0,0,0];
    _rag setMass 1e10;
    _rag attachTo [player, [0,0,0], "Spine3"];
    _rag setVelocity [0,0,6];
    player allowDamage false;
    detach _rag;
    0 = _rag spawn {
        deleteVehicle _this;
        player allowDamage true;
    };
};


//[ player ] call ACE_medical_treatment_fnc_fullHealLocal;


#include "\a3\editor_f\Data\Scripts\dikCodes.h";


execVM "Credits.sqf";

execvm "Surrender.sqf";

["Escape From Arma","Perks_Menu_Key", "Open Perks Menu",
{
	createdialog "PerkMenu";
    _level = player getvariable ["Level",0];
    _money = player getvariable ["HG_Cash",1000];
    hintSilent format["Level  -  %1  |  Money  -  %2",str _level ,str _money];
}
, "", [DIK_NUMPAD5, [false, false, false]]] call CBA_fnc_addKeybind;

east setFriend [resistance, 0];
resistance setFriend [east, 0];
east setFriend [civilian, 0];
resistance setFriend [civilian, 0];
civilian setFriend [resistance, 0];
civilian setFriend [east, 0];
civilian setFriend [civilian, 0];

["Escape From Arma","Holster_Weapon_key", "Holster Weapon",
{
    player action ["SWITCHWEAPON",player,player,-1];
    waitUntil {currentWeapon player == "" or {primaryWeapon player == "" && handgunWeapon player == ""}};
}
, "", [DIK_0, [false, false, false]]] call CBA_fnc_addKeybind;

["Escape From Arma","lock_key", "Lock/Unlock Vehicle",
{
    if(cursorObject isKindOf "Car" or cursorObject isKindOf "LandVehicle") then
    {
        _locked = locked cursorObject;
        [_locked,cursorObject] call fnc_key;
    };
}
, "", [DIK_Y, [false, false, false]]] call CBA_fnc_addKeybind;

["Escape From Arma","suicide_key", "Suicide",
{
    if(player getVariable ["ACE_isUnconscious", false] or incapacitatedState player == "SHOOTING" or incapacitatedState player == "UNCONSCIOUS") then
    {
        player setDamage 1;
    };
}
, "", [DIK_K, [true, true, false]]] call CBA_fnc_addKeybind;


["Escape From Arma","Call_Group_key", "Call Group",
{
    if(count units group player > 1) then
    {
        {_x setpos position player} forEach units group player;
    }
    else
    {
        hint"You do not have a group.";
    };
}
, "", [DIK_DECIMAL, [true, true, false]]] call CBA_fnc_addKeybind;

["Escape From Arma","ragdoll_key", "Play dead",
{
[] spawn
{
   sleep 0.1;
   call KK_fnc_forceRagdoll;
   sleep 4;
   player setCaptive 1;
   player enablesimulation false;
   player addaction ["Get up",
   {
	  _playDeadAddaction = _this select 2;
	  player setUnconscious false;
	  player enablesimulation true;
	  sleep 2;
	  player switchmove "";
	  player removeAction _playDeadAddaction;
	  player setCaptive 0;
	}];
};
}, "", [DIK_ADD, [true, false, false]]] call CBA_fnc_addKeybind;

["Escape From Arma","AI_inventory_key", "Open AI inventory",
{
    if(cursorobject in units group player and player distance cursorobject < 100) then
    {
        if(isPlayer cursorobject) exitWith{};
        cursorobject action ["GEAR", cursorobject nearObjects ["WeaponHolder", 20] select 0];
    };
}
, "", [DIK_L, [false, true, false]]] call CBA_fnc_addKeybind;
