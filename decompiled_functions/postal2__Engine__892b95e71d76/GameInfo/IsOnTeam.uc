Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.IsOnTeam'
function IsOnTeam()
{
	local @NULL Other;

	// End:0x77
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bTeamGame, __NFUN_119__(Other, none)), Other.bIsPlayer), __NFUN_119__(Other.PlayerReplicationInfo.Team, none)), __NFUN_154__(Other.PlayerReplicationInfo.Team.TeamIndex, TeamNum)))
	{
		return true;
	}
	return false;
	return;
}
