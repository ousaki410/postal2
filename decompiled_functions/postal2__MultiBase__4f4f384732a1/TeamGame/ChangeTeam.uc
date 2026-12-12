Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.ChangeTeam'
function ChangeTeam()
{
	local @NULL Other;

	// End:0x1F
	if(__NFUN_130__(bMustJoinBeforeStart, GameReplicationInfo.bMatchHasBegun))
	{
		return false;
	}
	// End:0x6B
	if(__NFUN_130__(Other.__NFUN_303__('PlayerController'), Other.PlayerReplicationInfo.bOnlySpectator))
	{
		Other.PlayerReplicationInfo.Team = none;
		return true;
	}
	NewTeam = Teams[int(PickTeam(byte(Num), Other))];
	// End:0xA5
	if(__NFUN_153__(NewTeam.Size, MaxTeamSize))
	{
		return false;
	}
	// End:0xC8
	if(__NFUN_114__(Other.PlayerReplicationInfo.Team, NewTeam))
	{
		return false;
	}
	Other.StartSpot = none;
	// End:0x11B
	if(__NFUN_119__(Other.PlayerReplicationInfo.Team, none))
	{
		Other.PlayerReplicationInfo.Team.RemoveFromTeam(Other);
	}
	// End:0x199
	if(NewTeam.AddToTeam(Other))
	{
		BroadcastLocalizedMessage(GameMessageClass, 3, Other.PlayerReplicationInfo, none, NewTeam);
		// End:0x199
		if(__NFUN_130__(bNewTeam, __NFUN_119__(PlayerController(Other), none)))
		{
			GameEvent("TeamChange", __NFUN_112__("", string(Num)), Other.PlayerReplicationInfo);
		}
	}
	// End:0x1D5
	if(Other.__NFUN_303__('PlayerController'))
	{
		PlayerController(Other).__NFUN_546__("Team", string(NewTeam.TeamIndex), true);
	}
	return true;
	return;
}
