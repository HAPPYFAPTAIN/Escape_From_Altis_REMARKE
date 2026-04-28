addMissionEventHandler ["EntityKilled",{          
          
params ["_killed", "_killer", "_instigator"];    
    

if (side group _killed isEqualTo east or side group _killed isEqualTo west or side group _killed isEqualTo resistance or side group _killed isEqualTo civilian) then       
{     
	_BloodType = selectRandom["BloodPool_01_Medium_New_F","BloodPool_01_Medium_New_F","BloodPool_01_Large_New_F","BloodSplatter_01_Large_New_F","BloodPool_01_Medium_New_F"];
	_bloodpool = createvehicle [_BloodType, position _killed, [], 0, "FORM"];    
	if(_killer distance _bloodpool > 200) exitWith{deletevehicle _bloodpool;};  
	
	_bloodpool enablesimulation false;  
	_bloodpool setObjectScale 0.001;
	_bloodpool attachTo [_killed, [0, 0, 0.03]];  
	_bloodTimer = 3.1;
	if(_BloodType == "BloodPool_01_Medium_New_F") then {_bloodTimer = 3.1};
	if(_BloodType == "BloodPool_01_Large_New_F") then {_bloodTimer = 0.9};
	if(_BloodType == "BloodSplatter_01_Large_New_F") then {_bloodTimer = 1};
	
	
	
	[_bloodpool, _bloodTimer] spawn 
	{
		_blood = _this select 0;
		_bloodTimer1 = _this select 1;
		
		_setDirRandom = random [1, 180, 360];
		_blood setDir _setDirRandom;
		_blood setObjectScale 0.001;
		sleep 4;
		
		detach _blood;
		_blood setposATL getposATL _blood;
		
		while{getObjectScale _blood < _bloodTimer1} do
		{

			sleep 0.08;
			_oldBloodPool = getObjectScale _blood;
			_blood setObjectScale _oldBloodPool + 0.0025;
			
			if(player distance _blood > 200) exitwith{deletevehicle _blood};
		};  
	};
};
}];  
