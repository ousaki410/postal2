Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameStats.GameEvent'
function GameEvent()
{
	local string GEvent;

	// End:0x101
	if(__NFUN_123__(MpPlayer(Who.Owner).StatsPassword, ""))
	{
		// End:0x8F
		if(__NFUN_119__(Who, none))
		{
			// End:0x56
			if(__NFUN_132__(Who.bBot, Who.bOnlySpectator))
			{
				return;
			}
			Out = __NFUN_112__(__NFUN_112__("", Who.PlayerName), MpPlayer(Who.Owner).StatsPassword);			
		}
		else
		{
			Out = "-1";
		}
		geDesc = Desc;
		tab = __NFUN_112__("", __NFUN_236__(9));
		ReplaceText(geDesc, tab, "_");
		Logf(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("", Header()), "G"), __NFUN_236__(9)), GEvent), __NFUN_236__(9)), Out), __NFUN_236__(9)), geDesc));
	}
	return;
}
