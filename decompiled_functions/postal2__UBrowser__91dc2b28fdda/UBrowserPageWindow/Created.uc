Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPageWindow.Created'
function Created()
{
	local int S;

	super(UWindowWindow).Created();
	TC.R = 0;
	TC.G = 0;
	TC.B = 0;
	TC.A = 255;
	ControlFont = 9;
	ControlWidth = __NFUN_171__(WinWidth, ControlWidthPercent);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, ControlWidth), float(2));
	ControlOffset = 4.0000000;
	// End:0xEF
	if(__NFUN_123__(PageHeaderText, ""))
	{
		PageHeader = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 0.0000000, ControlOffset, WinWidth, ControlHeight));
		PageHeader.SetText(PageHeaderText);
		PageHeader.SetFont(9);
		PageHeader.bActive = false;
		__NFUN_184__(ControlOffset, ControlHeight);
	}
	HelpColor.R = 180;
	HelpColor.G = 40;
	HelpColor.B = 40;
	HelpColor.A = 255;
	BodyTop = ControlOffset;
	BodyHeight = __NFUN_175__(WinHeight, ControlOffset);
	BodyLeft = BodyBorderLeftRight;
	BodyWidth = __NFUN_175__(WinWidth, __NFUN_171__(BodyBorderLeftRight, float(2)));
	return;
}
