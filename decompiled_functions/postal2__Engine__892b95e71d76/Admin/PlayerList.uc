Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Admin.PlayerList'
exec function PlayerList()
{
	local @NULL PRI;

	__NFUN_231__("Player List:");
	// End:0x5A
	foreach Outer.__NFUN_313__(Class'Engine.PlayerReplicationInfo', PRI)
	{
		__NFUN_231__(__NFUN_112__(__NFUN_168__(__NFUN_168__(PRI.PlayerName, "(ping"), string(PRI.Ping)), ")"));		
	}	
	return;
}
