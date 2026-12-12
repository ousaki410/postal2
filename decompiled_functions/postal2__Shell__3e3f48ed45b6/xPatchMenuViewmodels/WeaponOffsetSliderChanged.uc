Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuViewmodels.WeaponOffsetSliderChanged'
function WeaponOffsetSliderChanged()
{
	local name XYZ;

	// End:0x1A1
	if(bUpdate)
	{
		// End:0x6C
		if(__NFUN_254__(XYZ, 'X'))
		{
			mafh = __NFUN_172__(__NFUN_171__(WeaponOffsetSliderX.GetValue(), float(15)), float(30));
			pafh = "Postal2Game.xPatchManager fWeaponXoffset";			
		}
		else
		{
			// End:0xCF
			if(__NFUN_254__(XYZ, 'Y'))
			{
				mafh = __NFUN_172__(__NFUN_171__(WeaponOffsetSliderY.GetValue(), float(15)), float(30));
				pafh = "Postal2Game.xPatchManager fWeaponYoffset";				
			}
			else
			{
				// End:0x12F
				if(__NFUN_254__(XYZ, 'Z'))
				{
					mafh = __NFUN_172__(__NFUN_171__(WeaponOffsetSliderZ.GetValue(), float(15)), float(30));
					pafh = "Postal2Game.xPatchManager fWeaponZoffset";
				}
			}
		}
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", pafh), string(mafh)));
		Class'Postal2Game.P2Weapon'.static.ViewmodelSettingsUpdated(P2Player(GetPlayerOwner()), false);
		// End:0x1A1
		if(__NFUN_130__(__NFUN_129__(OverwriteCheckbox.bChecked), __NFUN_129__(RestoringDefaults)))
		{
			ShowWarning(InfoTitle, OverwriteDisText);
		}
	}
	return;
}
