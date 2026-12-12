Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.NotifyPawnKilled'
function NotifyPawnKilled()
{
	// End:0x24
	if(__NFUN_129__(bExecuting))
	{
		ExecutionLevel = __NFUN_249__(__NFUN_146__(ExecutionLevel, ExecutionKillGain), MaxExecutionLevel);
	}
	// End:0x77
	if(__NFUN_119__(PLBaseGameState(P2GameInfoSingle(Level.Game).TheGameState), none))
	{
		__NFUN_165__(PLBaseGameState(P2GameInfoSingle(Level.Game).TheGameState).ExecutionKills);
	}
	// End:0x9F
	if(__NFUN_130__(bHintGainingExecution, __NFUN_154__(ExecutionLevel, MaxExecutionLevel)))
	{
		bHintGainingExecution = false;
		UpdateHudHints();
	}
	return;
}
