Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.AddBot'
function AddBot()
{
	local string botName;

	// End:0x0D
	if(__NFUN_129__(bAutoFillBots))
	{
		return false;
	}
	NewBot = SpawnBot(botName);
	// End:0x43
	if(__NFUN_114__(NewBot, none))
	{
		__NFUN_232__("Failed to spawn bot.");
		return false;
	}
	BroadcastLocalizedMessage(GameMessageClass, 1, NewBot.PlayerReplicationInfo);
	NewBot.PlayerReplicationInfo.PlayerID = __NFUN_165__(CurrentID);
	__NFUN_165__(NumBots);
	// End:0xAA
	if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
	{
		RestartPlayer(NewBot);		
	}
	else
	{
		NewBot.__NFUN_113__('Dead', 'MPStart');
	}
	return true;
	return;
}
