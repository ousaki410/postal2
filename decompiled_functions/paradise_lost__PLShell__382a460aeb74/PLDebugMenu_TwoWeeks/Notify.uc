Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLDebugMenu_TwoWeeks.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x34B
		case 2:
			// End:0x348
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x61
					case ResetCopsChoice:
						GetPlayerOwner().ConsoleCommand("ResetCops");
						GoBack();
						HideMenu();
						// End:0x348
						break;
					// End:0xA3
					case CompleteTodaysErrandsChoice:
						GetPlayerOwner().ConsoleCommand("SetTodaysErrandsComplete");
						GoBack();
						HideMenu();
						// End:0x348
						break;
					// End:0xC1
					case MondayChoice:
						GoBack();
						HideMenu();
						startday(0);
						// End:0x348
						break;
					// End:0xDF
					case TuesdayChoice:
						GoBack();
						HideMenu();
						startday(1);
						// End:0x348
						break;
					// End:0xFE
					case WednesdayChoice:
						GoBack();
						HideMenu();
						startday(2);
						// End:0x348
						break;
					// End:0x11D
					case ThursdayChoice:
						GoBack();
						HideMenu();
						startday(3);
						// End:0x348
						break;
					// End:0x13C
					case FridayChoice:
						GoBack();
						HideMenu();
						startday(4);
						// End:0x348
						break;
					// End:0x15B
					case SaturdayChoice:
						GoBack();
						HideMenu();
						startday(5);
						// End:0x348
						break;
					// End:0x17A
					case SundayChoice:
						GoBack();
						HideMenu();
						startday(6);
						// End:0x348
						break;
					// End:0x199
					case MondayChoice2:
						GoBack();
						HideMenu();
						startday(7);
						// End:0x348
						break;
					// End:0x1B8
					case TuesdayChoice2:
						GoBack();
						HideMenu();
						startday(8);
						// End:0x348
						break;
					// End:0x1D7
					case WednesdayChoice2:
						GoBack();
						HideMenu();
						startday(9);
						// End:0x348
						break;
					// End:0x1F6
					case ThursdayChoice2:
						GoBack();
						HideMenu();
						startday(10);
						// End:0x348
						break;
					// End:0x215
					case FridayChoice2:
						GoBack();
						HideMenu();
						startday(11);
						// End:0x348
						break;
					// End:0x234
					case ShowdownChoice2:
						GoBack();
						HideMenu();
						startday(12);
						// End:0x348
						break;
					// End:0x253
					case ApocalypseChoice2:
						GoBack();
						HideMenu();
						startday(13);
						// End:0x348
						break;
					// End:0x284
					case LoadoutChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("loadout");
						// End:0x348
						break;
					// End:0x2FB
					case WarpChoice:
						Root.ShowModal(Root.CreateWindow(Class'PLShell.PLShellMapListFrame', __NFUN_172__(__NFUN_175__(Root.WinWidth, float(CustomMapWidth)), float(2)), __NFUN_172__(__NFUN_175__(Root.WinHeight, float(CustomMapHeight)), float(2)), float(CustomMapWidth), float(CustomMapHeight), self));
						// End:0x348
						break;
					// End:0x334
					case DisableDebugChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("enabledebugmenu");
						// End:0x348
						break;
					// End:0x345
					case BackChoice:
						GoBack();
						// End:0x348
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x34E
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x348! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
