Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGameMulti.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x100
		case 2:
			switch(C)
			{
				// End:0x34
				case ResumeChoice:
					ResumeGame();
					// End:0xFD
					break;
				// End:0x8C
				case JoinChoice:
					JoinBrowserWindow = UBrowserMainWindow(Root.CreateWindow(Class'UTBrowser.UTBrowserMainWindow', 50.0000000, 30.0000000, 500.0000000, 300.0000000));
					JoinBrowserWindow.SelectInternet();
					GoToWindow(JoinBrowserWindow);
					// End:0xFD
					break;
				// End:0xA2
				case PlayerChoice:
					GoToMenu(Class'Shell.MenuPlayer');
					// End:0xFD
					break;
				// End:0xB8
				case QuitChoice:
					GoToMenu(Class'Shell.MenuDisconnectConfirmation');
					// End:0xFD
					break;
				// End:0xCE
				case OptionsChoice:
					GoToMenu(Class'Shell.MenuOptionsMulti');
					// End:0xFD
					break;
				// End:0xE4
				case AdminChoice:
					GoToMenu(Class'Shell.MenuAdmin');
					// End:0xFD
					break;
				// End:0xFA
				case AdminLoginChoice:
					GoToMenu(Class'Shell.MenuAdminLogin');
					// End:0xFD
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x103
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
