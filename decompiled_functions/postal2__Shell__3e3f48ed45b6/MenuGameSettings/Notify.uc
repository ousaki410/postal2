Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGameSettings.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x24D
		case 1:
			switch(C)
			{
				// End:0x34
				case AutoSaveCheckbox:
					AutoSaveCheckboxChanged();
					// End:0x24A
					break;
				// End:0x45
				case GoreCheckbox:
					GoreCheckboxChanged();
					// End:0x24A
					break;
				// End:0x56
				case InvHintsCheckbox:
					InvHintsCheckboxChanged();
					// End:0x24A
					break;
				// End:0x67
				case GameHintsCheckbox:
					GameHintsCheckboxChanged();
					// End:0x24A
					break;
				// End:0x78
				case MpHintsCheckbox:
					MpHintsCheckboxChanged();
					// End:0x24A
					break;
				// End:0x89
				case WeaponBobCheckbox:
					WeaponBobCheckboxChanged();
					// End:0x24A
					break;
				// End:0x9A
				case ItemSwitchCheckbox:
					ItemSwitchCheckboxChanged();
					// End:0x24A
					break;
				// End:0xAB
				case DamageFlashSlider:
					DamageFlashSliderChanged();
					// End:0x24A
					break;
				// End:0xBC
				case TracersCheckbox:
					TracersCheckboxChanged();
					// End:0x24A
					break;
				// End:0xCD
				case DrawTimeCheckbox:
					DrawTimeChanged();
					// End:0x24A
					break;
				// End:0xDE
				case StrictTimeCheckbox:
					StrictTimeChanged();
					// End:0x24A
					break;
				// End:0xEF
				case AchCheckbox:
					AchChanged();
					// End:0x24A
					break;
				// End:0x100
				case AutoAimSlider:
					AutoAimSliderChanged();
					// End:0x24A
					break;
				// End:0x111
				case CrouchToggleCheckbox:
					CrouchToggleCheckboxChanged();
					// End:0x24A
					break;
				// End:0x157
				case FoodCheckbox:
					xCheckboxChange("Postal2Game.xPatchManager bEatEffect", FoodCheckbox.GetValue());
					// End:0x24A
					break;
				// End:0x1A0
				case CatnipCheckbox:
					xCheckboxChange("Postal2Game.xPatchManager bCatnipEffect", CatnipCheckbox.GetValue());
					// End:0x24A
					break;
				// End:0x1E0
				case BloodCheckbox:
					xCheckboxChange("BaseFX.EffectMaker bSTPBloodFX", BloodCheckbox.GetValue());
					// End:0x24A
					break;
				// End:0x247
				case ClassicBackgroundCheckbox:
					// End:0x244
					if(bUpdate)
					{
						xCheckboxChange("Postal2Game.xPatchManager bClassicBackground", ClassicBackgroundCheckbox.GetValue());
						GetGameSingle().ChangeMenuBackground();
					}
					// End:0x24A
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x2C6
			break;
		// End:0x2C3
		case 2:
			switch(C)
			{
				// End:0x26A
				case RestoreChoice:
					SetDefaultValues();
					// End:0x2C0
					break;
				// End:0x27B
				case BackChoice:
					GoBack();
					// End:0x2C0
					break;
				// End:0x291
				case ReticleChoice:
					GoToMenu(Class'Shell.MenuReticle');
					// End:0x2C0
					break;
				// End:0x2A7
				case SelectorChoice:
					GoToMenu(Class'Shell.MenuSelectors');
					// End:0x2C0
					break;
				// End:0x2BD
				case WeaponsChoice:
					GoToMenu(Class'Shell.xPatchMenuWeapons');
					// End:0x2C0
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x2C6
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
