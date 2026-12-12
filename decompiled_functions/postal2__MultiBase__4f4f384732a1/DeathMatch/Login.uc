Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.Login'
event Login()
{
	local string Portal;

	// End:0x99
	if(__NFUN_151__(MaxLives, 0))
	{
		C = Level.ControllerList;
		J0x1F:

		// End:0x99 [Loop If]
		if(__NFUN_119__(C, none))
		{
			// End:0x82
			if(__NFUN_130__(__NFUN_119__(C.PlayerReplicationInfo, none), __NFUN_151__(C.PlayerReplicationInfo.NumLives, 1)))
			{
				Options = __NFUN_112__("?SpectatorOnly=true", Options);
				// [Explicit Break]
				goto J0x99;
			}
			C = C.nextController;
			// [Loop Continue]
			goto J0x1F;
		}
	}
	J0x99:

	NewPlayer = super(GameInfo).Login(Portal, Options, Error);
	// End:0xE7
	if(__NFUN_130__(bMustJoinBeforeStart, GameReplicationInfo.bMatchHasBegun))
	{
		MpPlayer(NewPlayer).bLatecomer = true;
	}
	// End:0x13B
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		// End:0x130
		if(NewPlayer.PlayerReplicationInfo.bOnlySpectator)
		{
			// End:0x12D
			if(__NFUN_129__(bCustomBots))
			{
				__NFUN_165__(InitialBots);
			}			
		}
		else
		{
			StandalonePlayer = NewPlayer;
		}
	}
	// End:0x24A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(NewPlayer.PlayerReplicationInfo.bOnlySpectator), __NFUN_114__(NewPlayer.PlayerReplicationInfo.Team, none)), __NFUN_119__(NewPlayer.PawnClass, none)), __NFUN_119__(EnemyRoster, none)), __NFUN_129__(EnemyRoster.BelongsOnTeam(NewPlayer.PawnClass))))
	{
		NewPlayer.PawnClass = EnemyRoster.DefaultPlayerClass;
		NewPlayer.__NFUN_546__("Class", string(EnemyRoster.DefaultPlayerClass), true);
		NewPlayer.ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Shell.MenuMulti MultiPlayerClass"), string(EnemyRoster.DefaultPlayerClass)));
	}
	InStatsPass = ParseOption(Options, "StatsPass");
	MpPlayer(NewPlayer).StatsPassword = InStatsPass;
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " Assigning stats password as: "), InStatsPass));
	return NewPlayer;
	return;
}
