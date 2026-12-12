Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuViewmodels.WeaponGlowSliderChanged'
function WeaponGlowSliderChanged()
{
	local float mafh;

	// End:0xC4
	if(bUpdate)
	{
		mafh = __NFUN_172__(__NFUN_171__(WeaponGlowSlider.GetValue(), float(128)), float(8));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.xPatchManager iWeaponBrightness"), string(mafh)));
		Class'Postal2Game.P2Weapon'.static.ViewmodelSettingsUpdated(P2Player(GetPlayerOwner()), false);
		// End:0xC4
		if(__NFUN_130__(__NFUN_129__(OverwriteCheckbox.bChecked), __NFUN_129__(RestoringDefaults)))
		{
			ShowWarning(InfoTitle, OverwriteDisText);
		}
	}
	return;
}
