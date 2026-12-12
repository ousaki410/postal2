Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.RestartPlayer'
function RestartPlayer()
{
	local @NULL aPlayer;

	// End:0x36
	if(__NFUN_130__(__NFUN_130__(bMustJoinBeforeStart, __NFUN_119__(MpPlayer(aPlayer), none)), MpPlayer(aPlayer).bLatecomer))
	{
		return;
	}
	// End:0x53
	if(aPlayer.PlayerReplicationInfo.bOutOfLives)
	{
		return;
	}
	// End:0x85
	if(__NFUN_130__(aPlayer.__NFUN_303__('Bot'), TooManyBots(aPlayer)))
	{
		aPlayer.__NFUN_279__();
		return;
	}
	super(GameInfo).RestartPlayer(aPlayer);
	return;
}
