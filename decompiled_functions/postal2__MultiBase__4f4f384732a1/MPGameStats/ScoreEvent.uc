Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameStats.ScoreEvent'
function ScoreEvent()
{
	local @NULL Who;

	// End:0x28
	if(__NFUN_132__(Who.bBot, Who.bOnlySpectator))
	{
		return;
	}
	// End:0xB0
	if(__NFUN_123__(MpPlayer(Who.Owner).StatsPassword, ""))
	{
		Logf(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("", Header()), "S"), __NFUN_236__(9)), Who.PlayerName), MpPlayer(Who.Owner).StatsPassword), __NFUN_236__(9)), string(Points)), __NFUN_236__(9)), Desc));
	}
	return;
}
