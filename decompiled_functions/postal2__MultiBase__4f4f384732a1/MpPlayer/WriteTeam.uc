Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPlayer.WriteTeam'
simulated function WriteTeam()
{
	// End:0x33
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		return;
	}
	__NFUN_546__("Class", string(PawnClass), true);
	ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Shell.MenuMulti MultiPlayerClass"), string(PawnClass)));
	// End:0xC2
	if(__NFUN_130__(__NFUN_119__(PlayerReplicationInfo, none), __NFUN_119__(PlayerReplicationInfo.Team, none)))
	{
		__NFUN_546__("Team", string(PlayerReplicationInfo.Team.TeamIndex), true);
	}
	return;
}
