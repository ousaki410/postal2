Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuBotmatchClientWindow.Created'
function Created()
{
	// End:0x13
	if(__NFUN_129__(bKeepMutators))
	{
		MutatorList = "";
	}
	CreatePages();
	CloseButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	CloseButton.SetText(BackText);
	StartButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(106)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	StartButton.SetText(StartText);
	super(UWindowWindow).Created();
	return;
}
