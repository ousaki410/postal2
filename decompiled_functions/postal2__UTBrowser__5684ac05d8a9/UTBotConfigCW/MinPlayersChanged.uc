Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBotConfigCW.MinPlayersChanged'
function MinPlayersChanged()
{
	// End:0x2A
	if(__NFUN_151__(int(MinPlayersEdit.GetValue()), 8))
	{
		MinPlayersEdit.SetValue("8");
	}
	// End:0x53
	if(__NFUN_150__(int(MinPlayersEdit.GetValue()), 0))
	{
		MinPlayersEdit.SetValue("0");
	}
	Class<DeathMatch>(BotmatchParent.GameClass).default.MinPlayers = int(MinPlayersEdit.GetValue());
	return;
}
