Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserEditFavoriteWindow.Paint'
function Paint()
{
	local @NULL C;

	t = GetLookAndFeelTexture();
	DrawUpBevel(C, ClientArea.WinLeft, __NFUN_174__(ClientArea.WinTop, ClientArea.WinHeight), ClientArea.WinWidth, 24.0000000, t);
	super.Paint(C, X, Y);
	return;
}
