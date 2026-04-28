params["_side"];
_tasks1 = player call BIS_fnc_tasksUnit;
{if(_x call BIS_fnc_taskCompleted) then {[_x] call BIS_fnc_deleteTask};} foreach _tasks1;
_tasksCurrent1 = player getVariable ["tasksAmount",0];
_tasksCompleted1 = player getVariable ["tasks_completed",0];
if(_tasksCompleted1 > _tasksCurrent1) then 
{
    player setVariable ["tasks_completed",_tasksCurrent1];
    private _tasksCurrent2 = player getVariable ["tasksAmount",0];
    private _tasksCompleted2 = player getVariable ["tasks_completed",0];
    hint format["Debug: An issue occurred within the task script, the issue may have been fixed: tasks_completed = %1. tasksAmount = %2", _tasksCurrent2,_tasksCompleted2];
};
sleep 0.1;
_tasksCurrent = player getVariable ["tasksAmount",0];
_tasksCompleted = player getVariable ["tasks_completed",0];
_tasks = player call BIS_fnc_tasksUnit;
if(count _tasks >= 3 or _tasksCurrent == 5 and _tasksCompleted != 5 or _tasksCurrent == 10 and _tasksCompleted != 10 or _tasksCurrent == 12 and _tasksCompleted != 12 or _tasksCurrent == 13 and _tasksCompleted != 13) exitWith {hint "You have reached the current maximum amount of tasks.";};
player setVariable ["tasksAmount",_tasksCurrent + 1];
switch(_side) do
{
    case east:
    {
        if(player getVariable "tasks_completed" >= 14) then
        {
            execVM "Tasks\Escape.sqf";
        };

        if(player getVariable "tasks_completed" == 5) then
        {
            [west] execVM "Tasks\Destroy ION Checkpoint.sqf";
        };

        if(player getVariable "tasks_completed" == 10) then
        {
            [west] execVM "Tasks\Kill UN SF.sqf";
        };
        if(player getVariable "tasks_completed" == 12) then
        {
            [west] execVM "Tasks\Kill UN Officer.sqf";
        };
        if(player getVariable "tasks_completed" == 13) then
        {
            if("destroy_emmision_device" call BIS_fnc_taskState == "ASSIGNED" or "destroy_emmision_device" call BIS_fnc_taskState == "CREATED" or "destroy_emmision_device" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{};
            if("destroy_emmision_device" call BIS_fnc_taskCompleted) exitWith {["destroy_emmision_device"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Secure Area.sqf"};

            _MoneyGain = player getVariable "MoneyGain";
            _MoneyGainTimes = _MoneyGain * 20;

            _taskDescription = format["ION have set up a checkpoint in the blue zone, secure it. Reward: $%1", _MoneyGainTimes];
            _taskMarker = ["destroy_emmision_device","map"] call BIS_fnc_taskSetType;

            [true, ["destroy_emmision_device"], [_taskDescription, "MAIN QUEST: Destroy emmision device", _taskMarker], [20893.7,19225.3,0.601668], 1, 3, true] call BIS_fnc_taskCreate;
            ["destroy_emmision_device","destroy"] call BIS_fnc_taskSetType;
            hint "Use the 'Begin special mission' button on your laptop to start the task. You cannot finish the task without explosives.";
        };
        
        if(player getVariable "tasks_completed" < 14 and !(player getVariable "tasks_completed" == 5) and !(player getVariable "tasks_completed" == 10) and !(player getVariable "tasks_completed" == 12) and !(player getVariable "tasks_completed" == 13)) then
        {
            _factionTasksOPFOR = selectRandom["Tasks\Kill Officer.sqf",
            "Tasks\Secure Area.sqf",
            "Tasks\Find a Fuel Canister.sqf",
            "Tasks\Find a Toolbox.sqf",
            "Tasks\Find 10 Banknotes.sqf",
            "Tasks\Bounty.sqf",
            "Tasks\Kill 5 Scavs.sqf",
            "Tasks\Collect Intel.sqf",
            "Tasks\Eliminate PMC Group.sqf",
            "Tasks\Extract From Red Zone.sqf",
            "Tasks\Extract From Purple Zone.sqf",
            "Tasks\Extract From Blue Zone.sqf",
            "Tasks\Rescue Hostage.sqf"];
            [west] execVM _factionTasksOPFOR;
        };
    };

    case west:
    {
        if(player getVariable "tasks_completed" >= 18) then
        {
            execVM "Tasks\Escape.sqf";
        };

        if(player getVariable "tasks_completed" == 5) then
        {
            [east] execVM "Tasks\Destroy ION Checkpoint.sqf";
        };

        if(player getVariable "tasks_completed" == 10) then
        {
            [east] execVM "Tasks\Kill UN SF.sqf";
        };
        if(player getVariable "tasks_completed" == 12) then
        {
            [east] execVM "Tasks\Kill UN Officer.sqf";
        };
        if(player getVariable "tasks_completed" == 13) then
        {
            if("destroy_emmision_device" call BIS_fnc_taskState == "ASSIGNED" or "destroy_emmision_device" call BIS_fnc_taskState == "CREATED" or "destroy_emmision_device" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{};
            if("destroy_emmision_device" call BIS_fnc_taskCompleted) exitWith {["destroy_emmision_device"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Secure Area.sqf"};

            _MoneyGain = player getVariable "MoneyGain";
            _MoneyGainTimes = _MoneyGain * 20;

            _taskDescription = format["ION have set up a checkpoint in the blue zone, secure it. Reward: $%1", _MoneyGainTimes];
            _taskMarker = ["destroy_emmision_device","map"] call BIS_fnc_taskSetType;

            [true, ["destroy_emmision_device"], [_taskDescription, "MAIN QUEST: Destroy emmision device", _taskMarker], [20893.7,19225.3,0.601668], 1, 3, true] call BIS_fnc_taskCreate;
            ["destroy_emmision_device","destroy"] call BIS_fnc_taskSetType;
            hint "Use the 'Begin special mission' button on your laptop to start the task. You cannot finish the task without explosives.";
        };

        if(player getVariable "tasks_completed" < 18 and !(player getVariable "tasks_completed" == 5) and !(player getVariable "tasks_completed" == 10) and !(player getVariable "tasks_completed" == 12) and !(player getVariable "tasks_completed" == 13)) then
        {
            _factionTasksOPFOR = selectRandom["Tasks\Kill Officer.sqf",
            "Tasks\Secure Area.sqf",
            "Tasks\Find a Fuel Canister.sqf",
            "Tasks\Find a Toolbox.sqf",
            "Tasks\Find 10 Banknotes.sqf",
            "Tasks\Kill 5 Scavs.sqf",
            "Tasks\Bounty.sqf",
            "Tasks\Collect Intel.sqf",
            "Tasks\Extract From Red Zone.sqf",
            "Tasks\Extract From Purple Zone.sqf",
            "Tasks\Extract From Blue Zone.sqf",
            "Tasks\Eliminate PMC Group.sqf",
            "Tasks\Rescue Hostage.sqf"];
            [resistance] execVM _factionTasksOPFOR;
        };
    };

    case resistance:
    {
        if(player getVariable "tasks_completed" >= 16) then
        {
            execVM "Tasks\Escape.sqf";
        };

        if(player getVariable "tasks_completed" == 5) then
        {
            [east] execVM "Tasks\Destroy ION Checkpoint.sqf";
        };

        if(player getVariable "tasks_completed" == 10) then
        {
            [east] execVM "Tasks\Kill UN SF.sqf";
        };
        if(player getVariable "tasks_completed" == 12) then
        {
            [east] execVM "Tasks\Kill UN Officer.sqf";
        };
        if(player getVariable "tasks_completed" == 13) then
        {
            if("destroy_emmision_device" call BIS_fnc_taskState == "ASSIGNED" or "destroy_emmision_device" call BIS_fnc_taskState == "CREATED" or "destroy_emmision_device" call BIS_fnc_taskState == "AUTOASSIGNED") exitWith{};
            if("destroy_emmision_device" call BIS_fnc_taskCompleted) exitWith {["destroy_emmision_device"] call BIS_fnc_deleteTask; [_side] execVM "Tasks\Destroy Emmision Device.sqf"};

            _MoneyGain = player getVariable "MoneyGain";
            _MoneyGainTimes = _MoneyGain * 20;

            _taskDescription = format["According to the documents you found the nuclear weather storms are being caused by a strange device operated by the United Nations. 
            These storms have also been named 'Emmisions' and the only way to survive it is to take shelter. 
            It is also documented that the ones that get caught in this storm have their brains scorched and their eyes melted. We must destroy this ravaging device at all costs. 
            Reward: $%1", _MoneyGainTimes];

            _taskMarker = ["destroy_emmision_device","map"] call BIS_fnc_taskSetType;

            [true, ["destroy_emmision_device"], [_taskDescription, "MAIN QUEST: Destroy emmision device", _taskMarker], [20893.7,19225.3,0.601668], 1, 3, true] call BIS_fnc_taskCreate;
            ["destroy_emmision_device","destroy"] call BIS_fnc_taskSetType;
            hint "Use the 'Begin special mission' button on your laptop to start the task. You cannot finish the task without explosives.";
        };

        if(player getVariable "tasks_completed" < 16 and !(player getVariable "tasks_completed" == 5) and !(player getVariable "tasks_completed" == 10) and !(player getVariable "tasks_completed" == 12) and !(player getVariable "tasks_completed" == 13)) then
        {
            _factionTasksOPFOR = selectRandom["Tasks\Kill Officer.sqf",
            "Tasks\Secure Area.sqf",
            "Tasks\Find a Fuel Canister.sqf",
            "Tasks\Find a Toolbox.sqf",
            "Tasks\Find 10 Banknotes.sqf",
            "Tasks\Bounty.sqf",
            "Tasks\Kill 5 Scavs.sqf",
            "Tasks\Collect Intel.sqf",
            "Tasks\Extract From Red Zone.sqf",
            "Tasks\Extract From Purple Zone.sqf",
            "Tasks\Extract From Blue Zone.sqf",
            "Tasks\Eliminate PMC Group.sqf",
            "Tasks\Rescue Hostage.sqf"];
            [east] execVM _factionTasksOPFOR;
        };
    };
};
