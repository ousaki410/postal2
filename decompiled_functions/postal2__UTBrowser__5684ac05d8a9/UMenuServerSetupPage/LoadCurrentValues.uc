Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuServerSetupPage.LoadCurrentValues'
function LoadCurrentValues()
{
	// End:0x38
	if(__NFUN_119__(MaxPlayersEdit, none))
	{
		MaxPlayersEdit.SetValue(string(Class<DeathMatch>(BotmatchParent.GameClass).default.MaxPlayers));
	}
	// End:0x70
	if(__NFUN_119__(MaxSpectatorsEdit, none))
	{
		MaxSpectatorsEdit.SetValue(string(Class<DeathMatch>(BotmatchParent.GameClass).default.MaxSpectators));
	}
	return;
}
