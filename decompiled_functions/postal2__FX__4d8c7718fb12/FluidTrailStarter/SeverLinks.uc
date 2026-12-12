Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.SeverLinks'
function SeverLinks()
{
	// End:0x115
	if(__NFUN_129__(bSevered))
	{
		// End:0x4A
		if(__NFUN_119__(FFlowTrail, none))
		{
			// End:0x4A
			if(__NFUN_132__(__NFUN_114__(FeederOwner, none), FeederOwner.bStoppedFlow))
			{
				FFlowTrail.ToggleFlow(0.0000000, false);
			}
		}
		// End:0x8C
		if(__NFUN_130__(__NFUN_119__(FeederOwner, none), __NFUN_114__(FeederOwner.FStarter, self)))
		{
			FeederOwner.bStarterInvalid = true;
			FeederOwner.FStarter = none;
		}
		FeederOwner = none;
		FFlowTrail = none;
		SpawnedFluid = none;
		// End:0xD7
		if(__NFUN_119__(Next, none))
		{
			// End:0xD0
			if(__NFUN_114__(Next.Prev, self))
			{
				Next.Prev = none;
			}
			Next = none;
		}
		// End:0x10D
		if(__NFUN_119__(Prev, none))
		{
			// End:0x106
			if(__NFUN_114__(Prev.Next, self))
			{
				Prev.Next = none;
			}
			Prev = none;
		}
		bSevered = true;
	}
	return;
}
