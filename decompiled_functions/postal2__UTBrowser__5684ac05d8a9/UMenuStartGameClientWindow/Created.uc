Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartGameClientWindow.Created'
function Created()
{
	super.Created();
	DedicatedButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(156)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	DedicatedButton.SetText(DedicatedText);
	DedicatedButton.SetHelpText(DedicatedHelp);
	ServerTab = Pages.AddPage(ServerText, Class'UTBrowser.UMenuServerSetupSC');
	return;
}
