Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSelectors.WSelectorComboChanged'
function WSelectorComboChanged()
{
	local string NewSelector;

	DPlayer = DudePlayer(GetPlayerOwner());
	// End:0x1E
	if(__NFUN_114__(DPlayer, none))
	{
		return;
	}
	// End:0x368
	if(bUpdate)
	{
		NewSelector = WSelectorCombo.GetValue();
		Preset = GetSelectorModeNumber(NewSelector);
		// End:0x78
		if(__NFUN_130__(__NFUN_123__(CurrentSelector, Class'GameTypes.DudePlayer'.default.WeaponSelectorClassName), __NFUN_123__(CurrentSelector, CustomSelector)))
		{
			return;
		}
		// End:0x112
		if(__NFUN_122__(CurrentSelector, CustomSelector))
		{
			DPlayer.RemoveWeaponSelector();
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("Set", "GameTypes.DudePlayer CustomWeaponSelectorClassName"), ""));
			DPlayer.WeaponSelectorClassName = DPlayer.default.WeaponSelectorClassName;
			DPlayer.AddWeaponSelector();
		}
		// End:0x130
		if(__NFUN_154__(Preset, 0))
		{
			DPlayer.SetupWeaponSelector(true);			
		}
		else
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentSelector), "MyGroupCellTex"), SetGroupCellTexName[Preset]));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentSelector), "MyGroupCellColor"), GetColorAsString(SetGroupCellColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentSelector), "MySelectedGroupElementColor"), GetColorAsString(SetSelectedGroupElementColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentSelector), "MySelectedWeaponElementColor"), GetColorAsString(SetSelectedWeaponElementColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentSelector), "MyAmmoBarBGColor"), GetColorAsString(SetAmmoBarBGColor[Preset])));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__(__NFUN_168__("Set", CurrentSelector), "MyAmmoBarColor"), GetColorAsString(SetAmmoBarColor[Preset])));
			DPlayer.SetupWeaponSelector(false);
		}
		WeaponSelectorPreset = Preset;
		GetPlayerOwner().ConsoleCommand(__NFUN_168__("Set MenuSelectors WeaponSelectorPreset", string(Preset)));
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " Changed Weapon Selector to preset: "), string(Preset)));
	}
	return;
}
