Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameStats.GameEvent'
function GameEvent()
{
	local string GEvent;

	// End:0x4E
	if(__NFUN_119__(Who, none))
	{
		// End:0x33
		if(__NFUN_132__(Who.bBot, Who.bOnlySpectator))
		{
			return;
		}
		Out = __NFUN_112__("", Who.PlayerName);		
	}
	else
	{
		Out = "-1";
	}
	geDesc = Desc;
	tab = __NFUN_112__("", __NFUN_236__(9));
	ReplaceText(geDesc, tab, "_");
	Logf(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("", Header()), "G"), __NFUN_236__(9)), GEvent), __NFUN_236__(9)), Out), __NFUN_236__(9)), geDesc));
	return;
}
