Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageBase.Created'
function Created()
{
	local int S;

	super(UWindowWindow).Created();
	TC = LabelColor;
	ControlFont = 9;
	ControlWidth = __NFUN_171__(WinWidth, ControlWidthPercent);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(__NFUN_171__(ControlWidth, float(2)), float(3))), float(2));
	ControlOffset = 4.0000000;
	// End:0xD2
	if(__NFUN_123__(PageHeaderText, ""))
	{
		PageHeader = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 0.0000000, ControlOffset, WinWidth, ControlHeight));
		PageHeader.SetText(PageHeaderText);
		PageHeader.SetFont(9);
		PageHeader.bActive = false;
		__NFUN_184__(ControlOffset, ControlHeight);
	}
	BodyTop = ControlOffset;
	BodyHeight = __NFUN_175__(WinHeight, ControlOffset);
	BodyLeft = BodyBorderLeftRight;
	BodyWidth = __NFUN_175__(WinWidth, __NFUN_171__(BodyBorderLeftRight, float(2)));
	return;
}
