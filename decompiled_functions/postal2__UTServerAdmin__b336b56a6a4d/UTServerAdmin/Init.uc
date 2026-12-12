Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.Init'
event Init()
{
	super.Init();
	// End:0x2B
	if(__NFUN_119__(SpectatorType, none))
	{
		Spectator = Level.__NFUN_278__(SpectatorType);		
	}
	else
	{
		Spectator = Level.__NFUN_278__(Class'UTServerAdmin.UTServerAdminSpectator');
	}
	// End:0x94
	if(__NFUN_119__(Spectator, none))
	{
		Spectator.PlayerReplicationInfo.bOnlySpectator = true;
		Spectator.PlayerReplicationInfo.PlayerName = ServerAdminSpectatorName;
		Spectator.Server = self;
	}
	LoadGameTypes();
	LoadMutators();
	__NFUN_231__(__NFUN_168__(__NFUN_168__(string(Class), "Initialized on Port"), string(WebServer.ListenPort)));
	return;
}
