Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFFlag.home.Timer'
function Timer()
{
	// End:0xAD
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Location, HomeBase.Location)), float(10)))
	{
		MPGameInfo(Level.Game).GameEvent("flag_returned_timeout", __NFUN_112__("", string(Team.TeamIndex)), none);
		BroadcastLocalizedMessage(MessageClass, 3, none, none, Team);
		__NFUN_231__(__NFUN_112__(string(self), " Home.Timer: had to sendhome"), 'Error');
		SendHome();
	}
	return;
}
