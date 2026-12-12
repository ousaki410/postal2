Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AchievementManager.PreBeginPlay'
event PreBeginPlay()
{
	local @NULL P;

	// End:0x4F
	foreach __NFUN_313__(Class'Engine.PlayerController', P)
	{
		// End:0x4E
		if(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_119__(P.GetEntryLevel(), Level)))
		{
			bDestroyed = __NFUN_279__();
		}		
	}	
	// End:0x85
	if(__NFUN_129__(bDestroyed))
	{
		Level.RegisterAchievementManager(self);
		// End:0x85
		if(__NFUN_129__(Level.IsSteamBuild()))
		{
			StatsReady();
		}
	}
	return;
}
