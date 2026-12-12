Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Fragment.Flying.BeginState'
simulated function BeginState()
{
	RandSpin(125000.0000000);
	// End:0x35
	if(__NFUN_176__(__NFUN_186__(float(RotationRate.Pitch)), float(10000)))
	{
		RotationRate.Pitch = 10000;
	}
	// End:0x5F
	if(__NFUN_176__(__NFUN_186__(float(RotationRate.Roll)), float(10000)))
	{
		RotationRate.Roll = 10000;
	}
	LinkMesh(Fragments[int(__NFUN_171__(__NFUN_195__(), float(numFragmentTypes)))]);
	// End:0xA6
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		LifeSpan = __NFUN_174__(20.0000000, __NFUN_171__(float(40), __NFUN_195__()));
	}
	__NFUN_280__(5.0000000, true);
	return;
}
