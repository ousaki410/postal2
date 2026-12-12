Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PhysicsVolume.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	Level.AddPhysicsVolume(self);
	// End:0x28
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		return;
	}
	// End:0x40
	if(bPainCausing)
	{
		PainTimer = __NFUN_278__(Class'Engine.VolumeTimer', self);
	}
	return;
}
