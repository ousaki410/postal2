Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.LimbBlood.AutoStart.BeginState'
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
