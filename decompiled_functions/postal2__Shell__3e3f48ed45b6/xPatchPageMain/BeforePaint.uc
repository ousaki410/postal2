Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageMain.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(__NFUN_171__(ControlWidth, float(2)), float(3))), float(2));
	TC.R = 255;
	TC.G = 255;
	TC.B = 255;
	Label.SetSize(CheckWidth, ControlHeight);
	Label.WinLeft = ControlLeft;
	RandomGunsCheckbox.SetSize(CheckWidth, ControlHeight);
	RandomGunsCheckbox.WinLeft = ControlLeft;
	BloodCheckbox.SetSize(CheckWidth, ControlHeight);
	BloodCheckbox.WinLeft = ControlLeft;
	FoodCheckbox.SetSize(CheckWidth, ControlHeight);
	FoodCheckbox.WinLeft = ControlLeft;
	CatnipCheckbox.SetSize(CheckWidth, ControlHeight);
	CatnipCheckbox.WinLeft = ControlLeft;
	DualSFXCheckbox.SetSize(CheckWidth, ControlHeight);
	DualSFXCheckbox.WinLeft = ControlLeft;
	Label3.SetSize(CheckWidth, ControlHeight);
	Label3.WinLeft = ControlLeft;
	ClassicBackgroundCheckbox.SetSize(CheckWidth, ControlHeight);
	ClassicBackgroundCheckbox.WinLeft = ControlLeft;
	MultiCheckbox.SetSize(CheckWidth, ControlHeight);
	MultiCheckbox.WinLeft = ControlLeft;
	MoveAchievementsCheckbox.SetSize(CheckWidth, ControlHeight);
	MoveAchievementsCheckbox.WinLeft = ControlLeft;
	return;
}
