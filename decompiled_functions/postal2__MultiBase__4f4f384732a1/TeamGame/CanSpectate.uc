Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.CanSpectate'
function CanSpectate()
{
	local @NULL Viewer;

	// End:0x0D
	if(__NFUN_114__(ViewTarget, none))
	{
		return false;
	}
	// End:0x63
	if(bOnlySpectator)
	{
		// End:0x61
		if(__NFUN_119__(Controller(ViewTarget), none))
		{
			return __NFUN_130__(__NFUN_119__(Controller(ViewTarget).PlayerReplicationInfo, none), __NFUN_129__(Controller(ViewTarget).PlayerReplicationInfo.bOnlySpectator));
		}
		return true;
	}
	// End:0xE8
	if(__NFUN_119__(Controller(ViewTarget), none))
	{
		return __NFUN_130__(__NFUN_130__(__NFUN_119__(Controller(ViewTarget).PlayerReplicationInfo, none), __NFUN_129__(Controller(ViewTarget).PlayerReplicationInfo.bOnlySpectator)), __NFUN_114__(Controller(ViewTarget).PlayerReplicationInfo.Team, Viewer.PlayerReplicationInfo.Team));
	}
	return __NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(ViewTarget), none), Pawn(ViewTarget).IsPlayerPawn()), __NFUN_114__(Pawn(ViewTarget).PlayerReplicationInfo.Team, Viewer.PlayerReplicationInfo.Team));
	return;
}
