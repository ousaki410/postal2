Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.P2DebugMenu_AW.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x1C6
		case 2:
			// End:0x1C3
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x60
					case MondayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 1");
						// End:0x1C3
						break;
					// End:0x92
					case TuesdayChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("setday 2");
						// End:0x1C3
						break;
					// End:0xC3
					case LoadoutChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("loadout");
						// End:0x1C3
						break;
					// End:0x13A
					case WarpChoice:
						Root.ShowModal(Root.CreateWindow(Class'Shell.DebugShellMapListFrame', __NFUN_172__(__NFUN_175__(Root.WinWidth, float(CustomMapWidth)), float(2)), __NFUN_172__(__NFUN_175__(Root.WinHeight, float(CustomMapHeight)), float(2)), float(CustomMapWidth), float(CustomMapHeight), self));
						// End:0x1C3
						break;
					// End:0x173
					case DisableDebugChoice:
						GoBack();
						HideMenu();
						GetPlayerOwner().ConsoleCommand("enabledebugmenu");
						// End:0x1C3
						break;
					// End:0x191
					case MondayChoice2:
						GoBack();
						HideMenu();
						startday(0);
						// End:0x1C3
						break;
					// End:0x1AF
					case TuesdayChoice2:
						GoBack();
						HideMenu();
						startday(1);
						// End:0x1C3
						break;
					// End:0x1C0
					case BackChoice:
						GoBack();
						// End:0x1C3
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x1C9
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x1C3! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
