// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLGimpController.BodyJuiceSquirtedOnMe

function BodyJuiceSquirtedOnMe()
{
	local @NULL Other;

	// End:0x73
	if(__NFUN_155__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
	{
		InterestPawn = Other;
		// End:0x52
		if(bPuke)
		{
			GetAngryFromDamage(10.0000000);
			MakeMoreAlert();
			CheckToPuke(, true);			
		}
		else
		{
			// End:0x73
			if(__NFUN_129__(__NFUN_281__('DanceWhenPissedOn')))
			{
				SetNextState(__NFUN_284__());
				GotoStateSave('DanceWhenPissedOn');
			}
		}
	}
	return;
}

// obj decompile PLPawns.PLGimpController.DanceWhenPissedOn.BeginState

event BeginState()
{
	super.BeginState();
	// End:0x52
	if(__NFUN_154__(MusicHandle, 0))
	{
		MusicHandle = FPSGameInfo(Level.Game).PlayMusicAttenuateExt(MyPawn, DiscoMusic, 0.0000000, 0.7500000, 100.0000000, 1.0000000);
	}
	return;
}

// obj decompile PLPawns.PLGimpController.DanceWhenPissedOn.DecideNextState

function DecideNextState()
{
	// End:0x2E
	if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.5000000), __NFUN_150__(TimesDanced, 5)))
	{
		__NFUN_165__(TimesDanced);
		__NFUN_113__(__NFUN_284__(), 'DanceAgain');		
	}
	else
	{
		// End:0x5E
		if(__NFUN_130__(__NFUN_255__(MyNextState, 'None'), __NFUN_255__(MyNextState, 'None')))
		{
			TimesDanced = 0;
			GotoNextState();			
		}
		else
		{
			TimesDanced = 0;
			__NFUN_113__('Thinking');
		}
	}
	return;
}

// obj decompile PLPawns.PLGimpController.DanceWhenPissedOn.EndState

event EndState()
{
	super.EndState();
	// End:0x3F
	if(__NFUN_155__(MusicHandle, 0))
	{
		FPSGameInfo(Level.Game).StopMusicExt(MusicHandle, 0.0000000);
		MusicHandle = 0;
	}
	return;
}
