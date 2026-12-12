Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.PostBeginPlay'
simulated function PostBeginPlay()
{
	local @NULL checkg;

	super.PostBeginPlay();
	Health = int(HealthMax);
	SetMaxHealth(int(HealthMax));
	checkg = FPSGameInfo(Level.Game);
	// End:0x54
	if(__NFUN_119__(checkg, none))
	{
		checkg.AddPawn(self);
	}
	NoisySpeed = __NFUN_171__(GroundSpeed, 0.9000000);
	return;
}
