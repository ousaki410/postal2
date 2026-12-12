Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSelectors.LoadValues'
function LoadValues()
{
	local float fVal;

	CurrentSelector = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "GameTypes.DudePlayer WeaponSelectorClassName"));
	CustomSelector = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "GameTypes.DudePlayer CustomWeaponSelectorClassName"));
	CurrentInvSelector = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "GameTypes.DudePlayer InventorySelectorClassName"));
	CustomInvSelector = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "GameTypes.DudePlayer CustomInventorySelectorClassName"));
	bUpdate = false;
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bUseWeaponSelector")));
	SelectorCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "GameTypes.P2WeaponSelector bFullScreen")));
	SelectorFullCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bWeaponSelectorAutoSwitch")));
	SelectorSwitchCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bUseInventorySelector")));
	InvSelectorCheckbox.SetValue(flag);
	WSelectorCombo.Clear();
	iVal = 0;
	J0x2E3:

	// End:0x313 [Loop If]
	if(__NFUN_150__(iVal, 3))
	{
		WSelectorCombo.AddItem(SelectorModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x2E3;
	}
	// End:0x336
	if(__NFUN_123__(CustomSelector, ""))
	{
		WSelectorCombo.SetValue(SelectorCustom);		
	}
	else
	{
		WSelectorCombo.SetValue(SelectorModes[WeaponSelectorPreset]);
	}
	ISelectorCombo.Clear();
	iVal = 0;
	J0x366:

	// End:0x396 [Loop If]
	if(__NFUN_150__(iVal, 3))
	{
		ISelectorCombo.AddItem(InvSelectorModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x366;
	}
	// End:0x3B9
	if(__NFUN_123__(CustomInvSelector, ""))
	{
		ISelectorCombo.SetValue(SelectorCustom);		
	}
	else
	{
		ISelectorCombo.SetValue(InvSelectorModes[InventorySelectorPreset]);
	}
	bUpdate = true;
	return;
}
