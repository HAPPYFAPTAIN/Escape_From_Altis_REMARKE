class dialogTest
{
	idd = 1234;

	class controls
	{


		class rscBackround: IGUIBack
		{
			idc = 2200;
			x = 0.298906 * safezoneW + safezoneX;
			y = 0.291 * safezoneH + safezoneY;
			w = 0.402187 * safezoneW;
			h = 0.407 * safezoneH;
		};
		class rscSpeedPerk: RscButton
		{
			idc = 1600;
			text = "Speed"; //--- ToDo: Localize;
			x = 0.335 * safezoneW + safezoneX;
			y = 0.379 * safezoneH + safezoneY;
			w = 0.0876563 * safezoneW;
			h = 0.044 * safezoneH;
			action = "execvm 'playerSpeed.sqf'";
			period = 0.0;
			font = "PuristaMedium";

		};
		class rscStealthPerk: RscButton
		{
			idc = 1601;
			text = "Stealth"; //--- ToDo: Localize;
			x = 0.335 * safezoneW + safezoneX;
			y = 0.489 * safezoneH + safezoneY;
			w = 0.0876563 * safezoneW;
			h = 0.044 * safezoneH;
			period = 0.0;
			action = "execvm 'Stealth.sqf'";
			font = "PuristaMedium";
		};
		class rscIntimidationPerk: RscButton
		{
			idc = 1602;
			text = "Intimidation"; //--- ToDo: Localize;
			x = 0.335 * safezoneW + safezoneX;
			y = 0.599 * safezoneH + safezoneY;
			w = 0.0876563 * safezoneW;
			h = 0.044 * safezoneH;
			action = "execvm 'Intimidation.sqf'";
			period = 0.0;
			font = "PuristaMedium";
		};
		class rscLeadershipPerk: RscButton
		{
			idc = 1603;
			text = "Survivor"; //--- ToDo: Localize;
			x = 0.577344 * safezoneW + safezoneX;
			y = 0.39 * safezoneH + safezoneY;
			w = 0.0876563 * safezoneW;
			h = 0.044 * safezoneH;
			period = 0.0;
			action = "execvm 'Survivor.sqf'";
			font = "PuristaMedium";
		};
		class rscSpeechPerk: RscButton
		{
			idc = 1604;
			text = "Charisma"; //--- ToDo: Localize;
			x = 0.577344 * safezoneW + safezoneX;
			y = 0.489 * safezoneH + safezoneY;
			w = 0.0876563 * safezoneW;
			h = 0.044 * safezoneH;
			period = 0.0;
			font = "PuristaMedium";
			action = "execvm 'Charisma.sqf'";
		};
		class rscStrengthPerk: RscButton
		{
			idc = 1605;
			text = "Strength"; //--- ToDo: Localize;
			x = 0.577344 * safezoneW + safezoneX;
			y = 0.599 * safezoneH + safezoneY;
			w = 0.0876563 * safezoneW;
			h = 0.044 * safezoneH;
			period = 0.0;
			action = "execvm 'Strength.sqf'";
			font = "PuristaMedium";
		};

	};

};