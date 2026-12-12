Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugOpenWindow.Paint'
function Paint()
{
	local @NULL C;

	t = GetLookAndFeelTexture();
	DrawUpBevel(C, ClientArea.WinLeft, __NFUN_174__(ClientArea.WinTop, ClientArea.WinHeight), ClientArea.WinWidth, 24.0000000, t);
	super.Paint(C, X, Y);
	return;
}
