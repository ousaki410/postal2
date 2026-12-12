Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuCheats.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	// End:0xAB
	if(__NFUN_154__(int(E), 2))
	{
		// End:0xAB
		if(__NFUN_119__(C, none))
		{
			i = 0;
			J0x30:

			// End:0x7A [Loop If]
			if(__NFUN_150__(i, 22))
			{
				// End:0x70
				if(__NFUN_114__(C, CheatsChoice[i]))
				{
					GetPlayerOwner().ConsoleCommand(CheatsText[i]);
					// [Explicit Break]
					goto J0x7A;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x30;
			}
			J0x7A:

			switch(C)
			{
				// End:0x97
				case NextChoice:
					GoToMenu(Class'PLShell.PLMenuCheatsMore');
					// End:0xAB
					break;
				// End:0xA8
				case BackChoice:
					GoBack();
					// End:0xAB
					break;
				// End:0xFFFF
				default:
					break;
			}
		}
		else
		{
		}/* !MISMATCHING REMOVE, tried If got Type:Else Position:0x0AB! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:If Position:0x010! */
}
