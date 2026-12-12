Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageWeapons.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, ControlWidth), float(2));
	ViewmodelsButton.WinLeft = __NFUN_175__(__NFUN_174__(WinLeft, __NFUN_172__(WinWidth, float(2))), __NFUN_172__(ButtonWidth, float(2)));
	ViewmodelsButton.WinTop = __NFUN_174__(WinTop, __NFUN_171__(ControlHeight, 0.5000000));
	ViewmodelsButton.SetSize(ButtonWidth, ButtonHeight);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(__NFUN_171__(ControlWidth, float(2)), float(3))), float(2));
	MuzzleFlashCombo.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), float(170)), __NFUN_174__(ControlHeight, float(3)));
	MuzzleFlashCombo.WinLeft = ControlLeft;
	MuzzleFlashCombo.EditBoxWidth = 170.0000000;
	GlockModeCombo.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), float(170)), __NFUN_174__(ControlHeight, float(3)));
	GlockModeCombo.WinLeft = ControlLeft;
	GlockModeCombo.EditBoxWidth = 170.0000000;
	RevolverModeCombo.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), float(170)), __NFUN_174__(ControlHeight, float(3)));
	RevolverModeCombo.WinLeft = ControlLeft;
	RevolverModeCombo.EditBoxWidth = 170.0000000;
	DynamicLights.SetSize(CheckWidth, ControlHeight);
	DynamicLights.WinLeft = ControlLeft;
	ShellsCheckbox.SetSize(CheckWidth, ControlHeight);
	ShellsCheckbox.WinLeft = ControlLeft;
	ShellsLifetimeSlider.SetSize(__NFUN_174__(CheckWidth, float(98)), ControlHeight);
	ShellsLifetimeSlider.SliderWidth = 100.0000000;
	ShellsLifetimeSlider.WinLeft = ControlLeft;
	SuperRifleCheckbox.SetSize(CheckWidth, ControlHeight);
	SuperRifleCheckbox.WinLeft = ControlLeft;
	GrenadeCheckbox.SetSize(CheckWidth, ControlHeight);
	GrenadeCheckbox.WinLeft = ControlLeft;
	BatCheckbox.SetSize(CheckWidth, ControlHeight);
	BatCheckbox.WinLeft = ControlLeft;
	return;
}
