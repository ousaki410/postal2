Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserEditFavoriteCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UWindowWindow).BeforePaint(C, X, Y);
	DescriptionEdit.WinWidth = __NFUN_175__(WinWidth, float(20));
	DescriptionEdit.EditBoxWidth = __NFUN_175__(WinWidth, float(140));
	TC.R = 0;
	TC.G = 0;
	TC.B = 0;
	TC.A = 255;
	DescriptionEdit.SetTextColor(TC);
	IPEdit.SetTextColor(TC);
	GamePortEdit.SetTextColor(TC);
	QueryPortEdit.SetTextColor(TC);
	return;
}
