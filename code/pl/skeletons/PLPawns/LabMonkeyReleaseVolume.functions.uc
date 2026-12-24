// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.LabMonkeyReleaseVolume.PostBeginPlay

simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x4B
	if(__NFUN_130__(__NFUN_255__(ExitPathNodeTag, 'None'), __NFUN_255__(ExitPathNodeTag, 'None')))
	{
		// End:0x4A
		foreach __NFUN_304__(Class'Engine.PathNode', ExitPathNode, ExitPathNodeTag)
		{
			// End:0x49
			if(__NFUN_119__(ExitPathNode, none))
			{
				// End:0x4A
				break;
			}			
		}		
	}
	return;
}

// obj decompile PLPawns.LabMonkeyReleaseVolume.Touch

event Touch()
{
	local @NULL Other;

	// End:0x0B
	if(bNotifiedMonkeys)
	{
		return;
	}
	// End:0x54
	if(__NFUN_119__(LabMonkey(Other), none))
	{
		// End:0x4B
		foreach __NFUN_313__(Class'PLPawns.LabMonkeyController', LabMonkeyC)
		{
			// End:0x4A
			if(__NFUN_119__(LabMonkeyC, none))
			{
				LabMonkeyC.NotifyReleaseFromPostalDude(ExitPathNode);
			}			
		}		
		bNotifiedMonkeys = true;
	}
	return;
}
