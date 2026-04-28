while {true} do
{
    sleep floor random [2900, 3200, 3800];
    10 setRain 1;
    10 setOvercast 1;
    10 setLightnings 1;
    setWind [10, 10, true];
    sleep 9;
    [] spawn tts_emission_fnc_startEmission;
	sleep 120;
	Zombies = true;
	publicVariable "Zombies";
	sleep 850;
	Zombies = false;
	publicVariable "Zombies";
};