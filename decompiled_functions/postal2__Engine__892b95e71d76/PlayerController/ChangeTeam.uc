Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ChangeTeam'
function ChangeTeam()
{
	local int N;

	OldTeam = PlayerReplicationInfo.Team;
	Level.Game.ChangeTeam(self, N, true);
	// End:0x98
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn, none), Level.Game.bTeamGame), __NFUN_119__(PlayerReplicationInfo.Team, OldTeam)))
	{
		Pawn.Died(none, Class'Engine.DamageType', Pawn.Location);
	}
	return;
}
