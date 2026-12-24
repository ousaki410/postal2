// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLHabibController.Trigger

function Trigger()
{
	local @NULL Other;

	// End:0x26
	if(MyPawn.__NFUN_303__('AuthorityFigure'))
	{
		PoliceTrigger(Other, EventInstigator);
		return;
	}
	MyPawn.bIgnoresSenses = false;
	MyPawn.bIgnoresHearing = false;
	// End:0x87
	if(MyPawn.bHasViolentWeapon)
	{
		// End:0x84
		if(__NFUN_129__(MyPawn.bNoTriggerAttackPlayer))
		{
			SetToAttackPlayer(FPSPawn(Other));
			GotoNextState();
		}		
	}
	else
	{
		SetAttacker(FPSPawn(EventInstigator));
		// End:0xB7
		if(__NFUN_119__(FPSPawn(EventInstigator), none))
		{
			InterestPawn = FPSPawn(EventInstigator);
		}
		DangerPos = Location;
		UseSafeRangeMin = 32000.0000000;
		GotoStateSave('FleeFromDanger');
	}
	return;
}
