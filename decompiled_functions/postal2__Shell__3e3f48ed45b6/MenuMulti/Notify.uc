Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMulti.Notify'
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
					// End:0x183
					break;
					break;
			}
		// End:0x180
		case 2:
			switch(C)
			{
				// End:0x46
				case BackChoice:
					GoBack();
					// End:0x17D
					break;
				// End:0x9E
				case JoinChoice:
					JoinBrowserWindow = UBrowserMainWindow(Root.CreateWindow(Class'UTBrowser.UTBrowserMainWindow', 50.0000000, 30.0000000, 500.0000000, 300.0000000));
					JoinBrowserWindow.SelectInternet();
					GoToWindow(JoinBrowserWindow);
					// End:0x17D
					break;
				// End:0x10C
				case HostChoice:
					StartGameClass = Class<UMenuStartGameWindow>(DynamicLoadObject("UTBrowser.UTStartGameWindow", Class'Core.Class'));
					GoToWindow(Root.CreateWindow(StartGameClass, 100.0000000, 100.0000000, 200.0000000, 200.0000000, self, true));
					// End:0x17D
					break;
				// End:0x164
				case OpenChoice:
					JoinBrowserWindow = UBrowserMainWindow(Root.CreateWindow(Class'UTBrowser.UTBrowserMainWindow', 50.0000000, 30.0000000, 500.0000000, 300.0000000));
					JoinBrowserWindow.ShowOpenWindow();
					GoToWindow(JoinBrowserWindow);
					// End:0x17D
					break;
				// End:0x17A
				case PlayerChoice:
					GoToMenu(Class'Shell.MenuPlayer');
					// End:0x17D
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x183
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
