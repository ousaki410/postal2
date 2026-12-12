Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorWindow.Resized'
function Resized()
{
	super.Resized();
	ClientArea.SetSize(ClientArea.WinWidth, __NFUN_175__(ClientArea.WinHeight, float(24)));
	CloseButton.WinLeft = __NFUN_175__(__NFUN_174__(ClientArea.WinLeft, ClientArea.WinWidth), float(52));
	CloseButton.WinTop = __NFUN_174__(__NFUN_174__(ClientArea.WinTop, ClientArea.WinHeight), float(4));
	return;
}
