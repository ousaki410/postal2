Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidDripFeeder.Pouring.Timer'
function Timer()
{
	// End:0xE7
	if(__NFUN_154__(TryToMake, 1))
	{
		// End:0xE4
		if(__NFUN_119__(TrailStarterClass, none))
		{
			FStarter = __NFUN_278__(TrailStarterClass, self,, NewSpawnPoint);
			FStarter.SetFluidType(MyType);
			Next = FStarter.StartFirstTrail(vect(0.0000000, 0.0000000, 1.0000000));
			FFlowTrail = FluidFlowTrail(Next);
			// End:0x8F
			if(__NFUN_119__(Next, none))
			{
				Next.Prev = self;				
			}
			else
			{
				// End:0xD6
				if(__NFUN_119__(FStarter, none))
				{
					// End:0xCF
					if(__NFUN_129__(FStarter.bDeleteMe))
					{
						FStarter.ToggleFlow(0.0000000, false);
						FStarter.__NFUN_279__();
					}
					FStarter = none;
				}
				Next = none;
				FFlowTrail = none;
			}
		}		
	}
	else
	{
		// End:0x15C
		if(__NFUN_154__(TryToMake, 2))
		{
			// End:0x15C
			if(__NFUN_119__(PuddleClass, none))
			{
				FPuddle = __NFUN_278__(PuddleClass, self,, NewSpawnPoint);
				FPuddle.SetFluidType(MyType);
				FPuddle.Prev = self;
				Next = FPuddle;
				// End:0x15C
				if(__NFUN_129__(bAllowPuddleRipples))
				{
					FPuddle.RemoveRipples();
				}
			}
		}
	}
	TryToMake = 0;
	return;
}
