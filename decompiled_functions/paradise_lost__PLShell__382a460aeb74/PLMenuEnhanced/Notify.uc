Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuEnhanced.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x69
		case 2:
			switch(C)
			{
				// End:0x34
				case BackChoice:
					GoBack();
					// End:0x66
					break;
				// End:0x63
				case StartChoice:
					// End:0x55
					if(__NFUN_119__(PickStartMenu, none))
					{
						JumpToMenu(PickStartMenu);						
					}
					else
					{
						JumpToMenu(Class'PLShell.PLMenuStart');
					}
					// End:0x66
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x6C
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
