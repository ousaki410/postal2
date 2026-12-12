Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.TryToMakeAuxFluids'
function TryToMakeAuxFluids()
{
	local @NULL OldNormal;

	// End:0xC2
	if(__NFUN_154__(TryToMake, 1))
	{
		// End:0xBF
		if(__NFUN_119__(TrailStarterClass, none))
		{
			// End:0x5F
			if(__NFUN_130__(__NFUN_119__(FTrail, none), __NFUN_151__(FTrail.Emitters.Length, 0)))
			{
				OldNormal = SuperSpriteEmitter(FTrail.Emitters[0]).ProjectionNormal;				
			}
			else
			{
				OldNormal = vect(0.0000000, 0.0000000, 1.0000000);
			}
			FStarter = __NFUN_278__(TrailStarterClass, self,, LastHitLocation);
			FStarter.SetFluidType(MyType);
			FStarter.FeederOwner = self;
			FStarter.StartFirstTrail(OldNormal);
		}		
	}
	else
	{
		// End:0x15E
		if(__NFUN_154__(TryToMake, 2))
		{
			// End:0x15E
			if(__NFUN_119__(PuddleClass, none))
			{
				FPuddle = __NFUN_278__(PuddleClass, self,, LastHitLocation);
				FPuddle.Instigator = Instigator;
				FPuddle.SetFluidType(MyType);
				// End:0x130
				if(__NFUN_129__(bAllowPuddleRipples))
				{
					FPuddle.RemoveRipples();
				}
				// End:0x15E
				if(__NFUN_119__(FTrail, none))
				{
					// End:0x15E
					if(FPuddle.CheckToDissolve(FTrail))
					{
						SeverTrail(0.0000000, false);
					}
				}
			}
		}
	}
	TryToMake = 0;
	return;
}
