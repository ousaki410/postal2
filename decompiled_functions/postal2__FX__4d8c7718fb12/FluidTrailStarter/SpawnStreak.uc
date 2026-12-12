Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.SpawnStreak'
function SpawnStreak()
{
	local @NULL ReturnValue;

	// End:0x0B
	if(bStoppedFlow)
	{
		return none;
	}
	SpawnedFluid = __NFUN_278__(SpawnClass,,, Location);
	// End:0xE4
	if(__NFUN_119__(SpawnedFluid, none))
	{
		// End:0x5E
		if(__NFUN_119__(Prev, none))
		{
			Prev.Next = SpawnedFluid;
			SpawnedFluid.Prev = Prev;
		}
		Prev = SpawnedFluid;
		SpawnedFluid.Next = self;
		FFlowTrail = FluidFlowTrail(SpawnedFluid);
		FFlowTrail.SetProjectionNormal(OldHitNormal);
		// End:0xD0
		if(__NFUN_119__(FeederOwner, none))
		{
			FeederOwner.FFlowTrail = FFlowTrail;
			FFlowTrail.FeederOwner = FeederOwner;
		}
		FFlowTrail.SetFluidType(MyType);
	}
	return SpawnedFluid;
	return;
}
