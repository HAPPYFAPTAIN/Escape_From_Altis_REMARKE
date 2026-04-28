private _eventType = selectRandom [1,2,3];
private _side = selectRandom [east,west,resistance];
_enemySide = _side;
if(_eventType == 1) then
{
	switch(_enemySide) do
	{
		case east:
		{
			[east,[west,resistance]] execVM "Events\killScavBoss.sqf";
		};

		case west:
		{
			[west,[east,resistance]] execVM "Events\killScavBoss.sqf";
		};

		case resistance:
		{
			[resistance,[east,west]] execVM "Events\killScavBoss.sqf";
		};
	};
};

if(_eventType == 2) then
{
	switch(_enemySide) do
	{
		case east:
		{
			[east,[west,resistance]] execVM "Events\Ambush SF Patrol.sqf";
		};

		case west:
		{
			[west,[east,resistance]] execVM "Events\Ambush SF Patrol.sqf";
		};

		case resistance:
		{
			[resistance,[east,west]] execVM "Events\Ambush SF Patrol.sqf";
		};
	};
};

if(_eventType == 3) then
{
	execVM "Events\Airdrop.sqf";
};