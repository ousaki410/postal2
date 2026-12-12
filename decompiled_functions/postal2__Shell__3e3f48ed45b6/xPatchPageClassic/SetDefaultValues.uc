Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.SetDefaultValues'
function SetDefaultValues()
{
	// End:0xAC
	if(__NFUN_114__(GameRadioGroup.GetSelectedButton(), ClassicGameRadio))
	{
		ClassicAnimsCheckbox.SetValue(true);
		ClassicHandsCheckbox.SetValue(false);
		MeleeBloodCheckbox.SetValue(true);
		ClassicZombiesCheckbox.SetValue(true);
		ClassicIconsCheckbox.SetValue(true);
		NoAWWeaponsCheckbox.SetValue(false);
		AllowExceptionsCheckbox.SetValue(false);
		ClassicCarsCheckbox.SetValue(true);
		ClassicDudeCheckbox.SetValue(false);		
	}
	else
	{
		ClassicAnimsCheckbox.SetValue(false);
		ClassicLoadCheckbox.SetValue(false);
		MeleeBloodCheckbox.SetValue(false);
		ClassicZombiesCheckbox.SetValue(false);
		ClassicIconsCheckbox.SetValue(false);
		NoAWWeaponsCheckbox.SetValue(true);
		AllowExceptionsCheckbox.SetValue(false);
		ClassicCarsCheckbox.SetValue(false);
		ClassicDudeCheckbox.SetValue(false);
	}
	return;
}
