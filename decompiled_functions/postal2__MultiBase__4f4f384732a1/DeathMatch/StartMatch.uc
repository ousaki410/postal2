Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.StartMatch'
function StartMatch()
{
	local bool btemp;

	__NFUN_113__('MatchInProgress');
	// End:0x2E
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		RemainingBots = InitialBots;		
	}
	else
	{
		RemainingBots = 0;
	}
	GameReplicationInfo.RemainingMinute = RemainingTime;
	super(GameInfo).StartMatch();
	btemp = bMustJoinBeforeStart;
	bMustJoinBeforeStart = false;
	J0x64:

	// End:0x95 [Loop If]
	if(__NFUN_130__(NeedPlayers(), __NFUN_150__(Num, 16)))
	{
		// End:0x8B
		if(AddBot())
		{
			__NFUN_166__(RemainingBots);
		}
		__NFUN_165__(Num);
		// [Loop Continue]
		goto J0x64;
	}
	bMustJoinBeforeStart = btemp;
	__NFUN_231__("START MATCH");
	return;
}
