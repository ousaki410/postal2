Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugVideoClient.Created'
function Created()
{
	local int ControlWidth;

	super(UWindowWindow).Created();
	ControlWidth = int(__NFUN_172__(WinWidth, 2.5000000));
	ControlLeft = __NFUN_145__(int(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), float(ControlWidth))), 2);
	ControlRight = int(__NFUN_174__(__NFUN_172__(WinWidth, float(2)), float(ControlLeft)));
	CenterWidth = __NFUN_144__(int(__NFUN_172__(WinWidth, float(4))), 3);
	CenterPos = __NFUN_145__(int(__NFUN_175__(WinWidth, float(CenterWidth))), 2);
	ResolutionCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', float(CenterPos), ControlOffset, float(CenterWidth), 1.0000000));
	ResolutionCombo.SetText(ResolutionText);
	ResolutionCombo.SetHelpText(ResolutionHelp);
	ResolutionCombo.SetFont(0);
	ResolutionCombo.SetEditable(false);
	__NFUN_184__(ControlOffset, float(25));
	BrightnessSlider = UWindowHSliderControl(CreateControl(Class'UWindow.UWindowHSliderControl', float(CenterPos), ControlOffset, float(CenterWidth), 1.0000000));
	BrightnessSlider.bNoSlidingNotify = true;
	BrightnessSlider.SetRange(2.0000000, 10.0000000, 1);
	BrightnessSlider.SetText(BrightnessText);
	BrightnessSlider.SetHelpText(BrightnessHelp);
	BrightnessSlider.SetFont(0);
	LoadAvailableSettings();
	return;
}
