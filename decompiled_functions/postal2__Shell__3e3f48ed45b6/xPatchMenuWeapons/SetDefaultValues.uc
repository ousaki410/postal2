Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuWeapons.SetDefaultValues'
function SetDefaultValues()
{
	bAsk = false;
	MuzzleFlashCombo.SetValue(MuzzleFlashModes[0]);
	GlockModeCombo.SetValue(GlockModes[2]);
	RevolverModeCombo.SetValue(RevolverModes[0]);
	DynamicLights.SetValue(false);
	GrenadeCheckbox.SetValue(false);
	SuperRifleCheckbox.SetValue(true);
	BatCheckbox.SetValue(false);
	ShellsCheckbox.SetValue(false);
	ShellsLifetimeSlider.SetValue(3.0000000);
	KeepBloodCheckbox.SetValue(false);
	RandomGunsCheckbox.SetValue(true);
	DualSFXCheckbox.SetValue(true);
	WeaponSwitchCheckbox.SetValue(false);
	DualWieldSwapCheckbox.SetValue(false);
	WeaponEmptyCheckbox.SetValue(true);
	bAsk = true;
	return;
}
