Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserOpenCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	C.Font = Root.Fonts[OpenCombo.Font];
	TextSize(C, OpenCombo.Text, XL, YL);
	EditWidth = __NFUN_175__(WinWidth, float(50));
	OpenCombo.WinLeft = __NFUN_172__(__NFUN_175__(WinWidth, EditWidth), float(2));
	OpenCombo.WinTop = __NFUN_172__(__NFUN_175__(WinHeight, OpenCombo.WinHeight), float(2));
	OpenCombo.SetSize(EditWidth, OpenCombo.WinHeight);
	OpenCombo.EditBoxWidth = __NFUN_175__(__NFUN_175__(OpenCombo.WinWidth, XL), float(20));
	super(UWindowWindow).BeforePaint(C, X, Y);
	OpenCombo.SetTextColor(TC);
	return;
}
