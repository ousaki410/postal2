Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugOpenWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	OKButton.WinLeft = __NFUN_175__(__NFUN_174__(ClientArea.WinLeft, ClientArea.WinWidth), float(104));
	OKButton.WinTop = __NFUN_174__(__NFUN_174__(ClientArea.WinTop, ClientArea.WinHeight), float(4));
	CloseButton.WinLeft = __NFUN_175__(__NFUN_174__(ClientArea.WinLeft, ClientArea.WinWidth), float(52));
	CloseButton.WinTop = __NFUN_174__(__NFUN_174__(ClientArea.WinTop, ClientArea.WinHeight), float(4));
	return;
}
