Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.HandleStarter'
function HandleStarter()
{
	local @NULL GroundHit;

	// End:0x108
	if(__NFUN_176__(HitNormal.Z, 1.0000000))
	{
		// End:0x44
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bStarterInvalid), __NFUN_114__(FStarter, none)), __NFUN_154__(TryToMake, 0)))
		{
			NewSpawnPoint = GroundHit;
		}
		// End:0xDF
		if(__NFUN_130__(NotMoving(), __NFUN_176__(__NFUN_225__(__NFUN_216__(GroundHit, NewSpawnPoint)), UseColRadius)))
		{
			// End:0xDC
			if(__NFUN_129__(bStarterInvalid))
			{
				// End:0xB4
				if(__NFUN_114__(FStarter, none))
				{
					// End:0xB1
					if(__NFUN_130__(__NFUN_154__(TryToMake, 0), __NFUN_242__(bFlowing, true)))
					{
						TryToMake = 1;
						StarterCollisionVel = HitVel;
						__NFUN_280__(TimeToMakeStarter, false);
					}					
				}
				else
				{
					// End:0xDC
					if(__NFUN_177__(HitNormal.Z, 0.9000000))
					{
						FStarter.MovedByExcessQuantity(HitNormal);
					}
				}
			}			
		}
		else
		{
			// End:0xF1
			if(__NFUN_154__(TryToMake, 1))
			{
				TryToMake = 0;
			}
			SeverStarter(0.0000000, false);
			bStarterInvalid = false;
		}		
	}
	else
	{
		// End:0x122
		if(__NFUN_154__(TryToMake, 1))
		{
			bStarterInvalid = false;
			TryToMake = 0;
		}
	}
	return;
}
