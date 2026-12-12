Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.Notify'
function Notify()
{
	local @NULL C;

	// End:0x412
	if(bInitialized)
	{
		switch(E)
		{
			// End:0x358
			case 1:
				switch(C)
				{
					// End:0x2D
					case GameRadioGroup:
						LoadValues();
						// End:0x355
						break;
					// End:0x82
					case ClassicAnimsCheckbox:
						CheckboxChange(__NFUN_112__("Postal2Game.xPatchManager bClassicAnimations", RGStr), ClassicAnimsCheckbox.GetValue());
						// End:0x355
						break;
					// End:0xD1
					case ClassicLoadCheckbox:
						CheckboxChange("Postal2Game.xPatchManager bClassicLoadScreens", ClassicLoadCheckbox.GetValue());
						// End:0x355
						break;
					// End:0xE2
					case ClassicIconsCheckbox:
						ClassicIconsCheckboxChanged();
						// End:0x355
						break;
					// End:0x134
					case ClassicZombiesCheckbox:
						CheckboxChange(__NFUN_112__("Postal2Game.xPatchManager bClassicZombies", RGStr), ClassicZombiesCheckbox.GetValue());
						// End:0x355
						break;
					// End:0x183
					case ClassicCarsCheckbox:
						CheckboxChange(__NFUN_112__("Postal2Game.xPatchManager bClassicCars", RGStr), ClassicCarsCheckbox.GetValue());
						// End:0x355
						break;
					// End:0x1D2
					case ClassicDudeCheckbox:
						CheckboxChange(__NFUN_112__("Postal2Game.xPatchManager bClassicDude", RGStr), ClassicDudeCheckbox.GetValue());
						// End:0x355
						break;
					// End:0x222
					case MeleeBloodCheckbox:
						CheckboxChange(__NFUN_112__("Postal2Game.xPatchManager bClassicMelee", RGStr), MeleeBloodCheckbox.GetValue());
						// End:0x355
						break;
					// End:0x273
					case NoAWWeaponsCheckbox:
						CheckboxChange(__NFUN_112__("Postal2Game.xPatchManager bNoAWWeapons", RGStr), __NFUN_129__(NoAWWeaponsCheckbox.GetValue()));
						// End:0x355
						break;
					// End:0x314
					case AllowExceptionsCheckbox:
						CheckboxChange(__NFUN_112__("Postal2Game.xPatchManager bAllowExceptions", RGStr), AllowExceptionsCheckbox.GetValue(), InfoTitle, OldskoolCrapText, __NFUN_130__(ClassicHandsCheckbox.GetValue(), AllowExceptionsCheckbox.GetValue()));
						// End:0x30B
						if(AllowExceptionsCheckbox.GetValue())
						{
							ShowExceptions();							
						}
						else
						{
							HideExceptions();
						}
						// End:0x355
						break;
					// End:0x325
					case ClassicHandsCheckbox:
						ClassicHandsCheckboxChanged();
						// End:0x355
						break;
					// End:0x336
					case ClassicModeCheckbox:
						ToggleClassicMode();
						// End:0x355
						break;
					// End:0x341
					case Exclude:
						// End:0x355
						break;
					// End:0x352
					case Include:
						SaveConfigs();
						// End:0x355
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x412
				break;
			// End:0x3E8
			case 2:
				switch(C)
				{
					// End:0x372
					case DisableChoice:
						DisableClassicMode();
					// End:0x3AA
					case Exclude:
						SetWDescription(xWeaponList(UWindowListBox(C).SelectedItem));
						Include.ClearSelectedItem();
						// End:0x3E5
						break;
					// End:0x3E2
					case Include:
						SetWDescription(xWeaponList(UWindowListBox(C).SelectedItem));
						Exclude.ClearSelectedItem();
						// End:0x3E5
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x412
				break;
			// End:0x400
			case 12:
				OnMouseList = xWeaponListBox(C);
				// End:0x412
				break;
			// End:0x40F
			case 9:
				OnMouseList = none;
				// End:0x412
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		super(UBrowserPageWindow).Notify(C, E);
		return;
	}
}
