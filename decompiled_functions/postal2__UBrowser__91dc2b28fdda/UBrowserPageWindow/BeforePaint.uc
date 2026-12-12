Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPageWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UWindowWindow).BeforePaint(C, X, Y);
	ControlWidth = __NFUN_171__(WinWidth, ControlWidthPercent);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, ControlWidth), float(2));
	EditWidth = __NFUN_172__(ControlWidth, float(2));
	CheckWidth = __NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), float(13));
	// End:0xFC
	if(__NFUN_119__(PageHeader, none))
	{
		C.Font = Root.Fonts[PageHeader.Font];
		TextSize(C, PageHeaderText, W, H);
		PageHeader.SetSize(W, H);
		PageHeader.WinLeft = __NFUN_172__(__NFUN_175__(WinWidth, PageHeader.WinWidth), float(2));
	}
	BodyHeight = __NFUN_175__(WinHeight, BodyTop);
	BodyWidth = __NFUN_175__(WinWidth, __NFUN_171__(BodyBorderLeftRight, float(2)));
	// End:0x1AC
	if(bHelpArea)
	{
		// End:0x152
		if(__NFUN_129__(helparea.WindowIsVisible()))
		{
			helparea.ShowWindow();
		}
		helparea.SetSize(__NFUN_175__(WinWidth, float(20)), HelpHeight);
		helparea.WinTop = __NFUN_175__(WinHeight, HelpHeight);
		helparea.WinLeft = 10.0000000;
		__NFUN_185__(BodyHeight, HelpHeight);
	}
	return;
}
