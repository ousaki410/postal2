Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.SpawnPuddle'
function SpawnPuddle()
{
	local @NULL FPuddle;

	// End:0x0B
	if(bStoppedFlow)
	{
		return;
	}
	// End:0x1DA
	if(__NFUN_119__(FFlowTrail, none))
	{
		PrevPos = Location;
		__NFUN_184__(PrevPos.Z, UseColRadius);
		NextPos = Location;
		__NFUN_185__(NextPos.Z, float(200));
		HitActor = __NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false);
		// End:0x1DA
		if(__NFUN_119__(HitActor, none))
		{
			keepdist = 600.0000000;
			// End:0x11F
			foreach __NFUN_309__(Class'Engine.Actor', CheckA, HitPos, HitNormal, NextPos, PrevPos)
			{
				HitPuddle = FluidPuddle(CheckA);
				// End:0x11E
				if(__NFUN_119__(HitPuddle, none))
				{
					// End:0x11E
					if(__NFUN_154__(int(HitPuddle.MyType), int(MyType)))
					{
						Dist = __NFUN_225__(__NFUN_216__(HitPuddle.Location, HitPos));
						// End:0x11E
						if(__NFUN_177__(keepdist, Dist))
						{
							keepdist = Dist;
							KeepPuddle = HitPuddle;
						}
					}
				}				
			}			
			// End:0x1DA
			if(__NFUN_119__(PuddleClass, none))
			{
				// End:0x1DA
				if(__NFUN_114__(KeepPuddle, none))
				{
					FPuddle = __NFUN_278__(PuddleClass,,, HitPos);
					FPuddle.SetFluidType(MyType);
					FPuddle.Prev = FFlowTrail;
					FPuddle.RemoveRipples();
					FPuddle.__NFUN_113__('WaitingToDie');
					// End:0x1B2
					if(__NFUN_119__(FDripFeeder, none))
					{
						FDripFeeder.ToggleFlow(0.0000000, false);
					}
					FFlowTrail.FPuddle = FPuddle;
					FFlowTrail.Next = FPuddle;
				}
			}
		}
	}
	SeverLinks();
	__NFUN_279__();
	return;
}
