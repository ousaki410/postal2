Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuWeapons.Notify'
function Notify()
{
	local @NULL C;

	super(MenuPerformanceAdvanced).Notify(C, E);
	switch(E)
	{
		// End:0x35B
		case 1:
			switch(C)
			{
				// End:0x34
				case MuzzleFlashCombo:
					MuzzleFlashComboChanged();
					// End:0x358
					break;
				// End:0x7E
				case DynamicLights:
					CheckboxChange("Postal2Game.xPatchManager bDynamicLights", DynamicLights.GetValue());
					// End:0x358
					break;
				// End:0x8F
				case GlockModeCombo:
					GlockModeChanged();
					// End:0x358
					break;
				// End:0xDD
				case GrenadeCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bSteamGrenadeLauncher", GrenadeCheckbox.GetValue());
				// End:0x124
				case SuperRifleCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bSuperRifle", SuperRifleCheckbox.GetValue());
					// End:0x358
					break;
				// End:0x170
				case BatCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bBaseballCounter", BatCheckbox.GetValue());
					// End:0x358
					break;
				// End:0x1F7
				case ShellsCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bShellCases", ShellsCheckbox.bChecked, WarningTitle, PerformanceText, ShellsCheckbox.bChecked);
					P2Weapon(GetPlayerOwner().Pawn.Weapon).SetupShell();
					// End:0x358
					break;
				// End:0x240
				case ShellsLifetimeSlider:
					SliderChanged("Postal2Game.xPatchManager ShellLifetime", ShellsLifetimeSlider.GetValue());
					// End:0x358
					break;
				// End:0x286
				case KeepBloodCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bKeepBlood", KeepBloodCheckbox.GetValue());
					// End:0x358
					break;
				// End:0x2CD
				case RandomGunsCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bRandomGuns", RandomGunsCheckbox.GetValue());
					// End:0x358
					break;
				// End:0x2DE
				case RevolverModeCombo:
					RevolverModeChanged();
					// End:0x358
					break;
				// End:0x325
				case DualSFXCheckbox:
					CheckboxChange("Postal2Game.xPatchManager bDualEffect", DualSFXCheckbox.GetValue());
					// End:0x358
					break;
				// End:0x336
				case WeaponSwitchCheckbox:
					WeaponSwitchCheckboxChanged();
					// End:0x358
					break;
				// End:0x344
				case WeaponEmptyCheckbox:
					WeaponEmptyCheckboxChanged();
				// End:0x355
				case DualWieldSwapCheckbox:
					DualWieldSwapCheckboxChanged();
					// End:0x358
					break;
				// End:0xFFFF
				default:
					break;
			}
			goto J0x386;
		// End:0x383
		case 2:
			switch(C)
			{
				// End:0x380
				case ViewmodelsChoice:
					GoToMenu(Class'Shell.xPatchMenuViewmodels');
					// End:0x383
					break;
					// End:0x383
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xFFFF
		default:
			J0x386:

			return;
			break;
	}
}
