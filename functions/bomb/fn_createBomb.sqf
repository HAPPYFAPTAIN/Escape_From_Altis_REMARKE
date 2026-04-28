_BombCase = createVehicle  ["Land_SatellitePhone_F", getPosATL _this, [], 0, "CAN_COLLIDE"];
_bomb = "DemoCharge_Remote_Ammo" createVehicle [0,0,0];
_BombCase setdir (getdir _this + 180);
_bomb attachTo [_BombCase, [-0.14, 0, -0.16]];
[_bomb, 90] remoteExec ["setDir", 0, true];

_duration = 0;
_Target = _BombCase;
_defuse = [
    _Target,
    "Defuse",
    "\a3\ui_f\data\IGUI\Cfg\Actions\Obsolete\ui_action_deactivate_ca",
    "\a3\ui_f\data\IGUI\Cfg\Actions\Obsolete\ui_action_deactivate_ca",
    "_this distance _target < 3",
    "_caller distance _target < 3",
    {
        params ["_target", "_caller", "_actionId", "_arguments"];
    	if ("ACE_DefusalKit" in (items (_this select 1)) or "ToolKit" in (items (_this select 1))) then { _duration = 7; } else { _duration = 15; };
    	if ("ACE_DefusalKit" in (items (_this select 1)) or "ToolKit" in (items (_this select 1))) then
        {
            titleText ["<t size='1.5' font='RobotoCondensed'>Defusing...</t>", "PLAIN DOWN",-3, true, true];
        	_defuser = createVehicle ["Land_Pliers_F", _caller, ["",""], 0, "CAN_COLLIDE"];
            _defuser attachto [_caller, [-0.2, 0.01, 0.06], "LeftHand"];
            _defuser setVectorDirAndUp [ [0,1,1], [0,0,1]];
            _target setVariable["Defuser",_defuser];
    	}
        else
        {
            titleText ["<t size='1.5' font='RobotoCondensed'>Defusing...</t>", "PLAIN DOWN",-3, true, true];
    	};
    },
    {},
    {
        if ("ACE_DefusalKit" in (items (_this select 1)) or "ToolKit" in (items (_this select 1))) then { bombChance = 0; } else { bombChance = random(2); };
        if(bombChance > 1) then
        {
            _strike = "IEDUrbanBig_Remote_Ammo" createVehicle (getposATL _target);
            _strike setdamage 1;
            deletevehicle _target;
        }
        else
        {
            titleText ["<t size='1.5' font='RobotoCondensed'>You have defused the bomb.</t>", "PLAIN DOWN",-3, true, true];
            sleep 1;
            _defuser = _target getVariable "Defuser";
            deletevehicle _defuser;
            _target setDamage 1;
            [_target] remoteExec ["removeAllActions"];
        };
        bombChance = nil;
	},
    {
        if ("ACE_DefusalKit" in (items (_this select 1)) or "ToolKit" in (items (_this select 1))) then
        {
            _defuser = _target getVariable "Defuser";
            deletevehicle _defuser;
        };
    },
    [_BombCase],
    _duration,
    111,
    true,
    false
] remoteExec ["BIS_fnc_holdActionAdd",[0,-2]select isDedicated, true];

sleep 1;
deleteVehicle _this;
while {alive _BombCase} do
{
    playSound3D ["a3\sounds_f\sfx\beep_target.wss", _bomb, false, getPosASL _bomb, 1, 1.3, 15];
    sleep 1;
};
