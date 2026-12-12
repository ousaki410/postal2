Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControls.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x29
		case 1:
			switch(C)
			{
				// End:0xFFFF
				default:
					// End:0x1BC
					break;
					break;
			}
		// End:0x1B9
		case 2:
			switch(C)
			{
				// End:0x51
				case MovementChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditMovement');
					// End:0x1B6
					break;
				// End:0x6D
				case ActionsChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditActions');
					// End:0x1B6
					break;
				// End:0x89
				case WeaponChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditWeapons');
					// End:0x1B6
					break;
				// End:0xA5
				case WeaponChoice2:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditWeapons2');
					// End:0x1B6
					break;
				// End:0xC1
				case InvChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditInv');
					// End:0x1B6
					break;
				// End:0xDD
				case MiscChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditMisc');
					// End:0x1B6
					break;
				// End:0xF9
				case MultiChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditMulti');
					// End:0x1B6
					break;
				// End:0x115
				case GamepadChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditGamepad');
					// End:0x1B6
					break;
				// End:0x131
				case GamepadChoice2:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditGamepad2');
					// End:0x1B6
					break;
				// End:0x14D
				case DisplayChoice:
					mnuNext = GoToMenu(Class'Shell.MenuControlsEditDisplay');
					// End:0x1B6
					break;
				// End:0x169
				case InputChoice:
					mnuNext = GoToMenu(Class'Shell.MenuInput');
					// End:0x1B6
					break;
				// End:0x1A2
				case H2PChoice:
					// End:0x18E
					if(PlatformIsSteamDeck())
					{
						mnuNext = GoToMenu(Class'Shell.MenuImageH2P_SteamDeck');						
					}
					else
					{
						mnuNext = GoToMenu(Class'Shell.MenuImageH2P');
					}
					// End:0x1B6
					break;
				// End:0x1B3
				case BackChoice:
					GoBack();
					// End:0x1B6
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x1BC
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
