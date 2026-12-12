Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageWeapons.AfterCreate'
function AfterCreate()
{
	local float fVal;

	super(UBrowserPageWindow).AfterCreate();
	MuzzleFlashCombo.Clear();
	iVal = 0;
	J0x1C:

	// End:0x4C [Loop If]
	if(__NFUN_150__(iVal, 2))
	{
		MuzzleFlashCombo.AddItem(MuzzleFlashModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x1C;
	}
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager iMFEffect")));
	MuzzleFlashCombo.SetValue(MuzzleFlashModes[iVal]);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bDynamicLights")));
	DynamicLights.SetValue(flag);
	GlockModeCombo.Clear();
	iVal = 0;
	J0x11F:

	// End:0x14F [Loop If]
	if(__NFUN_150__(iVal, 3))
	{
		GlockModeCombo.AddItem(GlockModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x11F;
	}
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager iGlockMode")));
	GlockModeCombo.SetValue(GlockModes[iVal]);
	RevolverModeCombo.Clear();
	iVal = 0;
	J0x1C4:

	// End:0x1F4 [Loop If]
	if(__NFUN_150__(iVal, 3))
	{
		RevolverModeCombo.AddItem(RevolverModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x1C4;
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
	ShellsLifetimeSlider.SetText(__NFUN_112__(__NFUN_112__(__NFUN_112__(ShellsLifetimeText, " ("), string(int(ShellsLifetimeSlider.GetValue()))), "s)"));
	bInitialized = true;
	return;
}
