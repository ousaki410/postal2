Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.P2DebugMenu_AWP.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x3D0
		case 2:
			// End:0x3CD
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x61
					case ResetCopsChoice:
						GetPlayerOwner().ConsoleCommand("ResetCops");
						GoBack();
						HideMenu();
						// End:0x3CD
						break;
					// End:0xA3
					case CompleteTodaysErrandsChoice:
						GetPlayerOwner().ConsoleCommand("SetTodaysErrandsComplete");
						GoBack();
						HideMenu();
						// End:0x3CD
						break;
					// End:0xD5
					case MondayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 1");
						// End:0x3CD
						break;
					// End:0x107
					case TuesdayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 2");
						// End:0x3CD
						break;
					// End:0x139
					case WednesdayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 3");
						// End:0x3CD
						break;
					// End:0x16B
					case ThursdayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 4");
						// End:0x3CD
						break;
					// End:0x19D
					case FridayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 5");
						// End:0x3CD
						break;
					// End:0x1CF
					case ShowdownChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 6");
						// End:0x3CD
						break;
					// End:0x201
					case ApocalypseChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 7");
						// End:0x3CD
						break;
					// End:0x232
					case LoadoutChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("loadout");
						// End:0x3CD
						break;
					// End:0x250
					case MondayChoice2:
						GoBack();
						HideMenu();
						startday(0);
						// End:0x3CD
						break;
					// End:0x26E
					case TuesdayChoice2:
						GoBack();
						HideMenu();
						startday(1);
						// End:0x3CD
						break;
					// End:0x28D
					case WednesdayChoice2:
						GoBack();
						HideMenu();
						startday(2);
						// End:0x3CD
						break;
					// End:0x2AC
					case ThursdayChoice2:
						GoBack();
						HideMenu();
						startday(3);
						// End:0x3CD
						break;
					// End:0x2CB
					case FridayChoice2:
						GoBack();
						HideMenu();
						startday(4);
						// End:0x3CD
						break;
					// End:0x2EA
					case ShowdownChoice2:
						GoBack();
						HideMenu();
						startday(5);
						// End:0x3CD
						break;
					// End:0x309
					case ApocalypseChoice2:
						GoBack();
						HideMenu();
						startday(6);
						// End:0x3CD
						break;
					// End:0x380
					case WarpChoice:
						Root.ShowModal(Root.CreateWindow(Class'Shell.DebugShellMapListFrame', __NFUN_172__(__NFUN_175__(Root.WinWidth, float(CustomMapWidth)), float(2)), __NFUN_172__(__NFUN_175__(Root.WinHeight, float(CustomMapHeight)), float(2)), float(CustomMapWidth), float(CustomMapHeight), self));
						// End:0x3CD
						break;
					// End:0x3B9
					case DisableDebugChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("enabledebugmenu");
						// End:0x3CD
						break;
					// End:0x3CA
					case BackChoice:
						GoBack();
						// End:0x3CD
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x3D3
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x3CD! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
