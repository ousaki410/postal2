Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchCW.Created'
function Created()
{
	CloseButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 32.0000000));
	CloseButton.SetText(BackText);
	ResetButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(230)), __NFUN_175__(WinHeight, float(24)), 112.0000000, 32.0000000));
	ResetButton.SetText(ResetText);
	super(UWindowWindow).Created();
	CloseButton.SetFont(9);
	ResetButton.SetFont(9);
	Pages = UWindowPageControl(CreateWindow(Class'UWindow.UWindowPageControl', 0.0000000, 0.0000000, WinWidth, WinHeight));
	Pages.SetMultiLine(true);
	Pages.AddPage(ClassicTabText, Class'Shell.xPatchPageClassic');
	Pages.AddPage(ClassicRGTabText, Class'Shell.xPatchPageClassicRG');
	return;
}
