Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuServerSetupPage.MaxSpectatorsChanged'
function MaxSpectatorsChanged()
{
	// End:0x2B
	if(__NFUN_151__(int(MaxSpectatorsEdit.GetValue()), 16))
	{
		MaxSpectatorsEdit.SetValue("16");
	}
	// End:0x54
	if(__NFUN_150__(int(MaxSpectatorsEdit.GetValue()), 0))
	{
		MaxSpectatorsEdit.SetValue("0");
	}
	Class<DeathMatch>(BotmatchParent.GameClass).default.MaxSpectators = int(MaxSpectatorsEdit.GetValue());
	return;
}
