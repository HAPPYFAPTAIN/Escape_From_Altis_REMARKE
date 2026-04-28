if (isServer) then
{
	_enemyEquipment = param [0,1,[999]];

	If (_enemyEquipment == 0) Then {missionNamespace setVariable ["Emissions",false]};
	If (_enemyEquipment == 1) Then {missionNamespace setVariable ["Emissions",true]};
};
