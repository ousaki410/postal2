Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.IsOnSquad'
function IsOnSquad()
{
	local @NULL C;

	// End:0x27
	if(__NFUN_119__(Bot(C), none))
	{
		return __NFUN_114__(Bot(C).Squad, self);
	}
	return __NFUN_114__(C, SquadLeader);
	return;
}
