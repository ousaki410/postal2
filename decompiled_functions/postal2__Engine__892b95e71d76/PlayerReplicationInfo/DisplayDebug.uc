Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerReplicationInfo.DisplayDebug'
simulated function DisplayDebug()
{
	local @NULL Canvas;

	// End:0x65
	if(__NFUN_119__(Team, none))
	{
		Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     PlayerName ", PlayerName), " Team "), Team.GetHumanReadableName()), " has flag "), string(HasFlag)));		
	}
	else
	{
		Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__("     PlayerName ", PlayerName), " NO Team"));
	}
	return;
}
