// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.SurvivalistController.AuthorityActOnPawnLooks

function AuthorityActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0x11D
	if(__NFUN_130__(__NFUN_130__(MyPawn.bPlayerIsEnemy, LookAtMe.bPlayer), DudeDressedAsDude(LookAtMe)))
	{
		// End:0xE3
		if(MyPawn.bHasViolentWeapon)
		{
			// End:0x85
			if(__NFUN_114__(Attacker, none))
			{
				InterestPawn = LookAtMe;
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				GotoStateSave('SightedHatedGuy');
				StateChange = 1;				
			}
			else
			{
				// End:0xDE
				if(__NFUN_129__(__NFUN_281__('SightedHatedGuy')))
				{
					MyPawn.DropBoltons(MyPawn.Velocity);
					SetAttacker(LookAtMe);
					MakeMoreAlert();
					SaveAttackerData(LookAtMe);
					GotoStateSave('RecognizeAttacker');
					StateChange = 1;
				}
			}
			return;			
		}
		else
		{
			DangerPos = LookAtMe.Location;
			GenSafeRangeMin();
			InterestPawn = LookAtMe;
			GotoStateSave('ShyToSafeDistance');
			StateChange = 1;
			return;
		}
	}
	super(PoliceController).AuthorityActOnPawnLooks(LookAtMe, StateChange);
	return;
}

// obj decompile PLPawns.SurvivalistController.CheckToPuke

function CheckToPuke()
{
	local float Modifier;

	// End:0x24
	if(__NFUN_180__(Modifier, float(99)))
	{
		super(PoliceController).CheckToPuke(Modifier, bForce, StateChange);
	}
	return;
}

// obj decompile PLPawns.SurvivalistController.InvestigateWetness.RunAwayOrFight

function RunAwayOrFight()
{
	local @NULL Dir;

	SetAttacker(InterestPawn);
	Focus = InterestPawn;
	// End:0x77
	if(__NFUN_130__(__NFUN_119__(MyPawn.MyLeader, none), __NFUN_119__(PoliceController(MyPawn.MyLeader.Controller), none)))
	{
		PoliceController(MyPawn.MyLeader.Controller).GoKilling();		
	}
	else
	{
		GoKilling();
	}
	return;
}

// obj decompile PLPawns.SurvivalistController.SightedHatedGuy.AttackHim

function AttackHim()
{
	MyPawn.DropBoltons(MyPawn.Velocity);
	GotoStateSave('AssessAttacker');
	return;
}

// obj decompile PLPawns.SurvivalistController.SightedHatedGuy.BeginState

function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	Focus = InterestPawn;
	StateCount = 0;
	MyPawn.SetMood(2, 1.0000000);
	// End:0x70
	if(__NFUN_130__(InterestPawn.bPlayer, __NFUN_151__(InterestPawn.Health, 0)))
	{
		bImportantDialog = true;		
	}
	else
	{
		bImportantDialog = false;
	}
	return;
}

// obj decompile PLPawns.SurvivalistController.SightedHatedGuy.EndState

function EndState()
{
	bImportantDialog = false;
	super(Object).EndState();
	return;
}

// obj decompile PLPawns.SurvivalistController.SightedHatedGuy.RecognizeHim

function RecognizeHim()
{
	local bool ReturnValue;

	// End:0x2F
	if(ConcernedAboutWeapon(P2Weapon(Attacker.Weapon)))
	{
		MakeMoreAlert();
		SayTime = 0.0000000;
		return true;
	}
	Dist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
	// End:0x10C
	if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
	{
		SayTime = 0.0000000;
		// End:0xC7
		if(MyPawn.bPlayerHater)
		{
			PrintDialogue("I hate you!");
			Say(MyPawn.myDialog.lLynchMob);			
		}
		else
		{
			PrintDialogue("Hey, it's the player enemy!");
			Say(MyPawn.myDialog.lSeesEnemy);
		}
		return true;		
	}
	else
	{
		// End:0x1DD
		if(__NFUN_132__(__NFUN_177__(__NFUN_195__(), __NFUN_172__(__NFUN_171__(float(2), Dist), P2Pawn(Attacker).ReportLooksRadius)), MyPawn.bRiotMode))
		{
			// End:0x192
			if(MyPawn.bPlayerHater)
			{
				PrintDialogue("I hate you!");
				SayTime = Say(MyPawn.myDialog.lLynchMob);				
			}
			else
			{
				PrintDialogue("Hey, it's the player enemy!");
				SayTime = Say(MyPawn.myDialog.lSeesEnemy);
			}
			return true;			
		}
		else
		{
			return false;
		}
	}
	return;
}
