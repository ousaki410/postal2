Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuWeapons.LoadValues'
function LoadValues()
{
	local float fVal;

	bUpdate = false;
	MuzzleFlashCombo.Clear();
	iVal = 0;
	J0x1E:

	// End:0x4E [Loop If]
	if(__NFUN_150__(iVal, 2))
	{
		MuzzleFlashCombo.AddItem(MuzzleFlashModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x1E;
	}
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager iMFEffect")));
	MuzzleFlashCombo.SetValue(MuzzleFlashModes[iVal]);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bDynamicLights")));
	DynamicLights.SetValue(flag);
	GlockModeCombo.Clear();
	iVal = 0;
	J0x121:

	// End:0x151 [Loop If]
	if(__NFUN_150__(iVal, 3))
	{
		GlockModeCombo.AddItem(GlockModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x121;
	}
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager iGlockMode")));
	GlockModeCombo.SetValue(GlockModes[iVal]);
	RevolverModeCombo.Clear();
	iVal = 0;
	J0x1C6:

	// End:0x1F6 [Loop If]
	if(__NFUN_150__(iVal, 3))
	{
		RevolverModeCombo.AddItem(RevolverModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x1C6;
	}
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager iRevolverMode")));
	RevolverModeCombo.SetValue(RevolverModes[iVal]);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bSteamGrenadeLauncher")));
	GrenadeCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bSuperRifle")));
	SuperRifleCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bBaseballCounter")));
	BatCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bShellCases")));
	ShellsCheckbox.SetValue(flag);
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager ShellLifetime")));
	ShellsLifetimeSlider.SetValue(fVal);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bKeepBlood")));
	KeepBloodCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bRandomGuns")));
	RandomGunsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bDualEffect")));
	DualSFXCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController bneverswitchonpickup")));
	WeaponSwitchCheckbox.SetValue(__NFUN_129__(flag));
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bAutoSwitchOnEmpty")));
	WeaponEmptyCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bDualWieldSwap")));
	DualWieldSwapCheckbox.SetValue(flag);
	bUpdate = true;
	return;
}
