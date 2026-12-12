Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PostBeginPlay'
event PostBeginPlay()
{
	local @NULL A;

	super.PostBeginPlay();
	SpawnDefaultHUD();
	// End:0x35
	if(__NFUN_123__(Level.LevelEnterText, ""))
	{
		ClientMessage(Level.LevelEnterText);
	}
	// End:0x4D
	if(__NFUN_181__(HackedFOV, float(0)))
	{
		DefaultFOV = HackedFOV;
	}
	DesiredFOV = DefaultFOV;
	FOV(DesiredFOV);
	SetViewTarget(self);
	// End:0x89
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		AddCheats();
	}
	GetSubtitleManager(SubtitleManager);
	return;
}
