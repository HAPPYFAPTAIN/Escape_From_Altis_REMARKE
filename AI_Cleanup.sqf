params["_player"];
while {true} do
{
    sleep 60;
    {
        _unit = _x;
        if({_x distance _unit < 1500} count allPlayers == 0 and !(_x inArea "inArea_FIA") and !(_x inArea "inArea_SOA") and !(_x inArea "inArea_ACP") and !(_x inArea "homeBaseMarker") and !(_x inArea "exclusionZone_1")
        and typeOf _x == "CUP_O_RU_Survivor_MSV_VSR93") then
        {
            sleep 0.4;
            deleteVehicle _x;
        };
    } foreach allUnits;
};
