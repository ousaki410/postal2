Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCPageBase.Created'
function Created()
{
	local Class TAClass;

	super(UWindowWindow).Created();
	TAClass = Class<UWindowDynamicTextArea>(DynamicLoadObject(TextAreaClass, Class'Core.Class'));
	// End:0x37
	if(__NFUN_114__(TAClass, none))
	{
		TAClass = Class'UBrowser.UBrowserIRCTextArea';
	}
	TextArea = UWindowDynamicTextArea(CreateControl(TAClass, 0.0000000, 0.0000000, WinWidth, WinHeight, self));
	EditControl = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', 0.0000000, __NFUN_175__(WinHeight, float(16)), WinWidth, 16.0000000));
	EditControl.SetFont(8);
	EditControl.SetNumericOnly(false);
	EditControl.SetMaxLength(400);
	EditControl.SetHistory(true);
	return;
}
