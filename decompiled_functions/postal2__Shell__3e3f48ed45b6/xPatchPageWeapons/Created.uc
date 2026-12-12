Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageWeapons.Created'
function Created()
{
	bInitialized = false;
	super.Created();
	ViewmodelsButton = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	ViewmodelsButton.SetText(ViewmodelsText);
	ViewmodelsButton.SetFont(9);
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 1.5000000));
	MuzzleFlashCombo = AddComboBox(MuzzleFlashText, MuzzleFlashHelp, ControlFont);
	DynamicLights = AddCheckbox(DynamicLightsText, DynamicLightsHelp, ControlFont);
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 0.5000000));
	ShellsCheckbox = AddCheckbox(ShellsText, ShellsHelp, ControlFont);
	ShellsLifetimeSlider = AddSlider(ShellsLifetimeText, ShellsLifetimeHelp, ControlFont, 1, 10);
	GlockModeCombo = AddComboBox(GlockText, GlockHelp, ControlFont);
	RevolverModeCombo = AddComboBox(RevolverBarText, RevolverBarHelp, ControlFont);
	SuperRifleCheckbox = AddCheckbox(SuperRifleText, SuperRifleHelp, ControlFont);
	GrenadeCheckbox = AddCheckbox(GrenadeText, GrenadeHelp, ControlFont);
	BatCheckbox = AddCheckbox(BatText, BatHelp, ControlFont);
	return;
}
