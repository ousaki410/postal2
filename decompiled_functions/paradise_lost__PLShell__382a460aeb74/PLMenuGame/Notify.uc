Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuGame.Notify'
function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x76
		case 2:
			switch(C)
			{
				// End:0x39
				case CheatsChoice:
					GoToMenu(Class'PLShell.PLMenuCheats');
					bUseSuper = false;
					// End:0x73
					break;
				// End:0x57
				case OptionsChoice:
					GoToMenu(Class'PLShell.PLMenuOptions');
					bUseSuper = false;
					// End:0x73
					break;
				// End:0x70
				case DebugChoice:
					LaunchDebugMenu();
					bUseSuper = false;
					// End:0x73
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x79
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x95
	if(bUseSuper)
	{
		super.Notify(C, E);		
	}
	else
	{
		super(ShellMenuCW).Notify(C, E);
	}
	return;
}
