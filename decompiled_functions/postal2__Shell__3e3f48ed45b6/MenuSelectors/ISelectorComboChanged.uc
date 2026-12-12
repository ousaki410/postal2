Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSelectors.ISelectorComboChanged'
function ISelectorComboChanged()
{
	local string NewSelector;

	DPlayer = DudePlayer(GetPlayerOwner());
	// End:0x1E
	if(__NFUN_114__(DPlayer, none))
	{
		return;
	}
	// End:0x3CB
	if(bUpdate)
	{
		NewSelector = ISelectorCombo.GetValue();
		Preset = GetInvSelectorModeNumber(NewSelector);
		// End:0x78
		if(__NFUN_130__(__NFUN_123__(CurrentInvSelector, Class'GameTypes.DudePlayer'.default.InventorySelectorClassName), __NFUN_123__(CurrentInvSelector, CustomInvSelector)))
		{
			return;
		}
		// End:0x115
		if(__NFUN_122__(CurrentInvSelector, CustomInvSelector))
		{
			DPlayer.RemoveInventorySelector();
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("Set", "GameTypes.DudePlayer CustomInventorySelectorClassName"), ""));
			DPlayer.InventorySelectorClassName = DPlayer.default.InventorySelectorClassName;
			DPlayer.AddInventorySelector();
		}
		// End:0x133
		if(__NFUN_154__(Preset, 0))
		{
			DPlayer.SetupInventorySelector(true);			
		}
		else
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "MyLeftArrow"), SetLeftArrow[Preset]));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "MyRightArrow"), SetRightArrow[Preset]));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "MySelectedColor"), GetColorAsString(SetSelectedColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "MyBackgroundColor"), GetColorAsString(SetBackgroundColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "MyBorderColor"), GetColorAsString(SetBorderColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "MyUnlockedArrowColor"), GetColorAsString(SetUnlockedArrowColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "MyLockedArrowColor"), GetColorAsString(SetLockedArrowColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentInvSelector), "FancyFont"), string(SetFancyFont[Preset])));
			DPlayer.SetupInventorySelector(false);
		}
		InventorySelectorPreset = Preset;
		GetPlayerOwner().ConsoleCommand(__NFUN_168__("Set MenuSelectors InventorySelectorPreset", string(Preset)));
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " Changed Inventory Menu to preset: "), string(Preset)));
	}
	return;
}
