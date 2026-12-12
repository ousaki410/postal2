Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuWeapons.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	AddTitle(TitleText, TitleFont, TitleAlign);
	// End:0x54
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		ViewmodelsChoice = AddChoice(ViewmodelsText, ViewmodelsHelp, ItemFont, ItemAlign, false);
	}
	RandomGunsCheckbox = AddCheckbox(RandomGunsText, RandomGunsHelp, ItemFont);
	WeaponSwitchCheckbox = AddCheckbox(WeaponSwitchText, WeaponSwitchHelp, ItemFont);
	WeaponEmptyCheckbox = AddCheckbox(WeaponEmptyText, WeaponEmptyHelp, ItemFont);
	DualWieldSwapCheckbox = AddCheckbox(DualWieldSwapText, DualWieldSwapHelp, ItemFont);
	DualSFXCheckbox = AddCheckbox(DualSFXText, DualSFXHelp, ItemFont);
	MuzzleFlashCombo = AddComboBox(MuzzleFlashText, MuzzleFlashHelp, ItemFont);
	DynamicLights = AddCheckbox(DynamicLightsText, DynamicLightsHelp, ItemFont);
	ShellsCheckbox = AddCheckbox(ShellsText, ShellsHelp, ItemFont);
	ShellsLifetimeSlider = AddSlider(ShellsLifetimeText, ShellsLifetimeHelp, ItemFont, 1, 10);
	KeepBloodCheckbox = AddCheckbox(KeepBloodText, KeepBloodHelp, ItemFont);
	GlockModeCombo = AddComboBox(GlockText, GlockHelp, ItemFont);
	// End:0x1A4
	if(bParadiseLost)
	{
		RevolverModeCombo = AddComboBox(RevolverBarText, RevolverBarHelp, ItemFont);
	}
	SuperRifleCheckbox = AddCheckbox(SuperRifleText, SuperRifleHelp, ItemFont);
	GrenadeCheckbox = AddCheckbox(GrenadeText, GrenadeHelp, ItemFont);
	BatCheckbox = AddCheckbox(BatText, BatHelp, ItemFont);
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}
