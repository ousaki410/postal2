Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.ChangeLoadOut'
function ChangeLoadOut()
{
	local @NULL P;

	NewLoadout = Class<MpPawn>(DynamicLoadObject(LoadoutName, Class'Core.Class'));
	// End:0xCF
	if(__NFUN_130__(__NFUN_119__(NewLoadout, none), __NFUN_132__(__NFUN_114__(MpTeamInfo(P.PlayerReplicationInfo.Team), none), MpTeamInfo(P.PlayerReplicationInfo.Team).BelongsOnTeam(NewLoadout))))
	{
		P.PawnClass = NewLoadout;
		// End:0xCF
		if(__NFUN_119__(P.Pawn, none))
		{
			P.ClientMessage(__NFUN_112__(NextCharacterMsg, P.PawnClass.default.MenuName));
		}
	}
	return;
}
