Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.PostBeginPlay'
function PostBeginPlay()
{
	// End:0x11
	if(bAlternateMode)
	{
		GoreLevel = 2;
	}
	super(P2GameInfo).PostBeginPlay();
	GameReplicationInfo.RemainingTime = RemainingTime;
	GetBotTeam(InitialBots);
	OverrideInitialBots();
	// End:0x8A
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(GameReplicationInfo.Teams[0], none), __NFUN_119__(EnemyRoster, none)), __NFUN_119__(MPGameReplicationInfo(GameReplicationInfo), none)))
	{
		MPGameReplicationInfo(GameReplicationInfo).DMRoster = EnemyRoster;
	}
	return;
}
