Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.StumpBlood.Spew.BeginState'
simulated function BeginState()
{
	super(Object).BeginState();
	// End:0x28
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		SelfDestroy(true);
		LifeSpan = 0.1000000;
	}
	return;
}
