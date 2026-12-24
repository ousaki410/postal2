// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLKrotchy.GetAnimIdle

simulated function GetAnimIdle()
{
	local name ReturnValue;

	return 's_idle_crotch';
	return;
}

// obj decompile PLPawns.PLKrotchy.SetupHead

function SetupHead()
{
	super(PersonPawn).SetupHead();
	// End:0x25
	if(__NFUN_119__(myHead, none))
	{
		myHead.SetDrawScale(0.1000000);
	}
	return;
}
