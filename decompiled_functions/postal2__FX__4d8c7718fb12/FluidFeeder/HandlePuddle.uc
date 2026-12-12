Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.HandlePuddle'
function HandlePuddle()
{
	local @NULL GroundHit;

	// End:0x26
	if(__NFUN_132__(__NFUN_114__(FPuddle, none), FPuddle.bDeleteMe))
	{
		FPuddle = none;
	}
	// End:0x14D
	if(__NFUN_119__(FPuddle, none))
	{
		// End:0x14A
		if(__NFUN_129__(FPuddle.bDeleteMe))
		{
			DistToNewPoint = __NFUN_225__(__NFUN_216__(GroundHit, FPuddle.Location));
			// End:0x120
			if(__NFUN_130__(__NFUN_130__(__NFUN_178__(DistToNewPoint, __NFUN_174__(FPuddle.UseColRadius, float(30))), __NFUN_130__(__NFUN_177__(FPuddle.Location.Z, __NFUN_175__(GroundHit.Z, float(FPuddle.10))), __NFUN_176__(FPuddle.Location.Z, __NFUN_174__(GroundHit.Z, float(FPuddle.10))))), __NFUN_179__(HitNormal.Z, 1.0000000)))
			{
				FPuddle.AddQuantity(__NFUN_171__(QuantityPerHit, DeltaTime), GroundHit, self);				
			}
			else
			{
				// End:0x143
				if(__NFUN_242__(SeverPuddle(FPuddle, 0.0000000, false), true))
				{
					SeverTrail(0.0000000, false);
				}
				FPuddle = none;
			}
		}		
	}
	else
	{
		// End:0x200
		if(__NFUN_179__(HitNormal.Z, 1.0000000))
		{
			// End:0x184
			if(__NFUN_130__(__NFUN_114__(FPuddle, none), __NFUN_154__(TryToMake, 0)))
			{
				NewSpawnPoint = GroundHit;
			}
			WithinArea = __NFUN_130__(NotMoving(), __NFUN_176__(__NFUN_225__(__NFUN_216__(GroundHit, NewSpawnPoint)), UseColRadius));
			// End:0x1DF
			if(__NFUN_154__(TryToMake, 0))
			{
				NewSpawnPoint = GroundHit;
				// End:0x1DC
				if(WithinArea)
				{
					// End:0x1DC
					if(__NFUN_242__(bFlowing, true))
					{
						SetupPuddleMake();
					}
				}				
			}
			else
			{
				// End:0x1FD
				if(__NFUN_129__(WithinArea))
				{
					// End:0x1FD
					if(__NFUN_154__(TryToMake, 2))
					{
						TryToMake = 0;
					}
				}
			}			
		}
		else
		{
			// End:0x213
			if(__NFUN_154__(TryToMake, 2))
			{
				TryToMake = 0;
			}
		}
	}
	return;
}
