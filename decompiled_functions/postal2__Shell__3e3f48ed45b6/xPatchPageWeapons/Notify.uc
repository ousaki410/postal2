Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageWeapons.Notify'
function Notify()
{
	local @NULL C;

	// End:0x2E7
	if(bInitialized)
	{
		switch(E)
		{
			// End:0x285
			case 1:
				switch(C)
				{
					// End:0x2D
					case MuzzleFlashCombo:
						MuzzleFlashComboChanged();
						// End:0x282
						break;
					// End:0x77
					case DynamicLights:
						CheckboxChange("Postal2Game.xPatchManager bDynamicLights", DynamicLights.GetValue());
						// End:0x282
						break;
					// End:0x88
					case GlockModeCombo:
						GlockModeChanged();
						// End:0x282
						break;
					// End:0xD6
					case GrenadeCheckbox:
						CheckboxChange("Postal2Game.xPatchManager bSteamGrenadeLauncher", GrenadeCheckbox.GetValue());
					// End:0x11D
					case SuperRifleCheckbox:
						CheckboxChange("Postal2Game.xPatchManager bSuperRifle", SuperRifleCheckbox.GetValue());
						// End:0x282
						break;
					// End:0x169
					case BatCheckbox:
						CheckboxChange("Postal2Game.xPatchManager bBaseballCounter", BatCheckbox.GetValue());
						// End:0x282
						break;
					// End:0x1F0
					case ShellsCheckbox:
						CheckboxChange("Postal2Game.xPatchManager bShellCases", ShellsCheckbox.GetValue(), WarningTitle, ShellsWarning, ShellsCheckbox.GetValue());
						P2Weapon(GetPlayerOwner().Pawn.Weapon).SetupShell();
						// End:0x282
						break;
					// End:0x26E
					case ShellsLifetimeSlider:
						SliderChanged("Postal2Game.xPatchManager ShellLifetime", ShellsLifetimeSlider.GetValue());
						ShellsLifetimeSlider.SetText(__NFUN_112__(__NFUN_112__(__NFUN_112__(ShellsLifetimeText, " ("), string(int(ShellsLifetimeSlider.GetValue()))), "s)"));
						// End:0x282
						break;
					// End:0x27F
					case RevolverModeCombo:
						RevolverModeChanged();
						// End:0x282
						break;
					// End:0xFFFF
					default:
						break;
				}
				goto J0x2E7;
			// End:0x2E4
			case 2:
				switch(C)
				{
					// End:0x2E1
					case ViewmodelsButton:
						// End:0x2DB
						if(__NFUN_119__(ShellRootWindow(Root), none))
						{
							ShellRootWindow(Root).GoBack();
							ShellRootWindow(Root).GoToMenu(Class'Shell.MenuOptions', Class'Shell.xPatchMenuViewmodels');
						}
						// End:0x2E4
						break;
						// End:0x2E4
						break;
					// End:0xFFFF
					default:
						break;
				}
			// End:0xFFFF
			default:
				break;
			}
	}
	else
	{
		J0x2E7:

		super(UBrowserPageWindow).Notify(C, E);
		return;
	}
}
