Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.PreLoadBot'
function PreLoadBot()
{
	// End:0x3C
	if(__NFUN_176__(float(Teams[0].Roster.Length), __NFUN_174__(__NFUN_171__(0.5000000, float(InitialBots)), float(1))))
	{
		Teams[0].AddRandomPlayer();
	}
	// End:0x78
	if(__NFUN_176__(float(Teams[1].Roster.Length), __NFUN_174__(__NFUN_171__(0.5000000, float(InitialBots)), float(1))))
	{
		Teams[1].AddRandomPlayer();
	}
	return;
}
