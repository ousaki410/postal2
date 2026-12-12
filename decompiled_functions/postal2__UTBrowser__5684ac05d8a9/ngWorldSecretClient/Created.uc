Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.ngWorldSecretClient.Created'
function Created()
{
	local int ControlWidth;

	ControlColor.R = 0;
	ControlColor.G = 0;
	ControlColor.B = 0;
	ControlColor.A = 255;
	ControlHeight = 24.0000000;
	ControlWidth = __NFUN_144__(int(__NFUN_172__(WinWidth, float(4))), 3);
	ControlPos = __NFUN_145__(int(__NFUN_175__(WinWidth, float(ControlWidth))), 2);
	ControlOffset = 20.0000000;
	ExplainArea = MenuWrappedTextControl(CreateControl(Class'UBrowser.MenuWrappedTextControl', float(ControlPos), ControlOffset, float(ControlWidth), ExplainAreaHeight));
	ExplainArea.SetFont(9);
	ExplainArea.SetTextColor(ControlColor);
	ExplainArea.SetText(ExplainText);
	ExplainArea.bShadow = false;
	ExplainArea.bCenterVertical = false;
	__NFUN_184__(ControlOffset, __NFUN_174__(ExplainAreaHeight, ControlHeight));
	PassEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', float(ControlPos), ControlOffset, float(ControlWidth), ControlHeight));
	PassEdit.SetText(PassText);
	PassEdit.SetFont(9);
	PassEdit.SetNumericOnly(false);
	PassEdit.SetMaxLength(16);
	__NFUN_184__(ControlOffset, ControlHeight);
	OKButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	OKButton.SetText(OKText);
	OKButton.SetFont(9);
	super(UWindowWindow).Created();
	return;
}
