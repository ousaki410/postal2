Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuGameSettingsBase.Created'
function Created()
{
	local int S;

	super(UBrowserPageWindow).Created();
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	// End:0x60
	if(__NFUN_114__(BotmatchParent, none))
	{
		__NFUN_231__(__NFUN_168__(string(self), "Error: Missing UMenuBotmatchClientWindow parent."));
	}
	SetupMapOptions();
	SetupNetworkOptions();
	return;
}
