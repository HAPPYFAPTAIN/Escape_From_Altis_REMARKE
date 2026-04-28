class Conversations
{

	class jobsACP
	{
		expression = "[east] call fnc_tasks";
		responses[] = {"exitACP", "backACP"};
		sentences[] =
		{
			"Do you have any jobs for me?",
			"If you want to earn some money take a look at this."
		};
	};

	class exitACP
	{
		exit = 1;
		expression = "nul = [ACPLeader, 'Good bye.', 'DIRECT', 3] call IP_fnc_simpleSentence;";
		sentences[] =
		{
			"I must get going now.",
			"Good luck soldier.";
		};
	};

	class openerACP
	{
		responses[] = {"jobsACP", "mercsACP", "exitACP"};
		sentences[] =
		{
			"Hello.",
			"Hello."
		};
		sound = "radioclick";
	};
	class backACP
	{
		responses[] = {"jobsACP", "mercsACP", "exitACP"};
		sentences[] =
		{
			"I'd like to know something else.",
			"Yes?"
		};
	};




	class mercsACP
	{
		responses[] = {"workACP", "backACP", "exitACP"};
		sentences[] =
		{
			"What is this 'organisation'?",
			"The organisation is called the People's Altian Communist Militia. We're fighting for the reunification of Altis and for the end of the democratic terror that was being unleashed on the altian citizens for hundreds of years by the altian goverment and their allies."
		};
	};

	class workACP
	{
		responses[] = {"backACP", "exitACP"};
		sentences[] =
		{
			"What are our missions like?",
			"Our missions are very risky and quite often costly. We will enter warzones all across the country and fight over territory and loot."
		};
	};








//====================================================================   -FIA-   ==========================================================================\\





	class jobsFIA
	{
		expression = "[resistance] call fnc_tasks";
		responses[] = {"exitFIA", "backFIA"};
		sentences[] =
		{
			"Do you have any jobs for me?",
			"If you want to earn some money take a look at this."
		};
	};



	class exitFIA
	{
		exit = 1;
		expression = "nul = [FIALeader, 'Good bye.', 'DIRECT', 3] call IP_fnc_simpleSentence;";
		sentences[] =
		{
			"I must get going now.",
			"Good luck soldier."
		};
	};

	class openerFIA
	{
		responses[] = {"jobsFIA", "mercsFIA", "exitFIA"};
		sentences[] =
		{
			"Hello.",
			"Hello."
		};
		sound = "radioclick";
	};
	class backFIA
	{
		responses[] = {"jobsFIA", "mercsFIA", "exitFIA"};
		sentences[] =
		{
			"I'd like to know something else.",
			"Yes?"
		};
	};

	class mercsFIA
	{
		responses[] = {"workFIA", "backFIA", "exitFIA"};
		sentences[] =
		{
			"What is this 'army'?",
			"Our organisation is called the Freedom and Independence army. The FIA was established due to the high presence of hostile foreign forces taking over control of Altis and forcing it's population into brutal conditions."
		};
	};
	class workFIA
	{
		responses[] = {"backFIA", "exitFIA"};
		sentences[] =
		{
			"What are our missions like?",
			"Our missions are very risky and quite often costly. We will enter warzones all across the country and fight over territory and loot."
		};
	};








//====================================================================   -SCAVS-   ==========================================================================\\






	class jobsSOA
	{
		expression = "[west] call fnc_tasks";
		responses[] = {"exitScavs", "backScavs"};
		sentences[] =
		{
			"Do you have any jobs for me?",
			"If you want to earn some money take a look at this."
		};
	};


	class exitScavs
	{
		exit = 1;
		sentences[] =
		{
			"I must get going now.",
			"Good luck soldier."
		};
	};

	class openerSOA
	{
		responses[] = {"jobsSOA", "mercsSOA", "exitScavs"};
		sentences[] =
		{
			"Hello.",
			"Hello."
		};
		sound = "radioclick";
	};
	class backScavs
	{
		responses[] = {"jobsSOA", "mercsSOA", "exitScavs"};
		sentences[] =
		{
			"I'd like to know something else.",
			"Yes?"
		};
	};

	class mercsSOA
	{
		responses[] = {"workSOA", "backScavs", "exitScavs"};
		sentences[] =
		{
			"What is this 'organisation'?",
			"We are the Scavs Of Altis. We are primarily focused on gathering items such as firearms, equipment and supplies. We also take part in missions that are coordinated all across the island."
		};
	};
	class workSOA
	{
		responses[] = {"backScavs", "exitScavs"};
		sentences[] =
		{
			"What are our missions like?",
			"Our missions are very risky and quite often costly. We will enter warzones all across the country and fight over territory and loot."
		};
	};













	//====================================================================   -TRADER-   ==========================================================================\\

	class TraderGZOpen
	{
		responses[] = {"TraderGZItem", "TraderGZGear", "TraderGZTrade"};
		sentences[] =
		{
			"Hello.",
			"What is it?"
		};
	};

	class TraderGZItem
	{
		exit = 1;
		expression = "GZTrader call HG_fnc_dialogOnLoadItems";
		sentences[] =
		{
			"I would like to buy some items.",
			"Alright.";
		};
	};

	class TraderGZGear
	{
		exit = 1;
		expression = "GZTrader call HG_fnc_dialogOnLoadGear";
		sentences[] =
		{
			"I would like to buy some gear.",
			"Alright.";
		};
	};



	class TraderGZTrade
	{
		exit = 1;
		expression = "GZTrader call HG_fnc_dialogOnLoadTrader";
		sentences[] =
		{
			"Lets trade",
			"Alright.";
		};
	};


};
