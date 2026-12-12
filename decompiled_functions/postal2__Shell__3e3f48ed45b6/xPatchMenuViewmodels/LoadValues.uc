Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuViewmodels.LoadValues'
function LoadValues()
{
	local float fVal;

	bUpdate = false;
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bOverwriteWeaponProperties")));
	OverwriteCheckbox.SetValue(flag);
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager fWeaponBob")));
	fVal = __NFUN_172__(__NFUN_175__(fVal, 1.0000000), 0.0500000);
	WeaponBobSlider.SetValue(fVal);
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager iWeaponBrightness")));
	fVal = __NFUN_172__(__NFUN_171__(fVal, float(8)), float(128));
	WeaponGlowSlider.SetValue(fVal);
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager fWeaponFOV")));
	fVal = __NFUN_172__(__NFUN_171__(fVal, float(25)), float(25));
	WeaponFOVSlider.SetValue(fVal);
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager fWeaponXoffset")));
	fVal = __NFUN_172__(__NFUN_171__(fVal, float(30)), float(15));
	WeaponOffsetSliderX.SetValue(fVal);
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager fWeaponYoffset")));
	fVal = __NFUN_172__(__NFUN_171__(fVal, float(30)), float(15));
	WeaponOffsetSliderY.SetValue(fVal);
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager fWeaponZoffset")));
	fVal = __NFUN_172__(__NFUN_171__(fVal, float(30)), float(15));
	WeaponOffsetSliderZ.SetValue(fVal);
	bUpdate = true;
	return;
}
