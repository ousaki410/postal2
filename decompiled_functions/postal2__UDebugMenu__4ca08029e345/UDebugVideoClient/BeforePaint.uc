Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugVideoClient.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UWindowWindow).BeforePaint(C, X, Y);
	ControlWidth = int(__NFUN_172__(WinWidth, 2.5000000));
	ControlLeft = __NFUN_145__(int(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), float(ControlWidth))), 2);
	ControlRight = int(__NFUN_174__(__NFUN_172__(WinWidth, float(2)), float(ControlLeft)));
	CenterWidth = __NFUN_144__(int(__NFUN_172__(WinWidth, float(4))), 3);
	CenterPos = __NFUN_145__(int(__NFUN_175__(WinWidth, float(CenterWidth))), 2);
	ResolutionCombo.SetSize(float(CenterWidth), 1.0000000);
	ResolutionCombo.WinLeft = float(CenterPos);
	ResolutionCombo.EditBoxWidth = 100.0000000;
	BrightnessSlider.SetSize(float(CenterWidth), 1.0000000);
	BrightnessSlider.SliderWidth = 100.0000000;
	BrightnessSlider.WinLeft = float(CenterPos);
	return;
}
