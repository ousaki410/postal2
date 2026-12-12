Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.Reset'
function Reset()
{
	super(GameInfo).Reset();
	ElapsedTime = __NFUN_147__(NetWait, 3);
	bWaitForNetPlayers = __NFUN_155__(int(Level.NetMode), int(NM_Standalone));
	bStartedCountDown = false;
	bFinalStartup = false;
	CountDown = default.CountDown;
	CountdownWaitForPlayers = default.CountdownWaitForPlayers;
	bCountdownWaitForPlayers = false;
	RemainingTime = __NFUN_144__(60, TimeLimit);
	__NFUN_113__('PendingMatch');
	return;
}
