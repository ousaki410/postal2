Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuOptions.Notify'
function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x60
		case 2:
			// End:0x60
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x44
					case AudioChoice:
						GoToMenu(Class'PLShell.PLMenuAudio');
						bUseSuper = false;
						// End:0x60
						break;
					// End:0x5D
					case CreditsChoice:
						RollCredits();
						bUseSuper = false;
						// End:0x60
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
		// End:0xFFFF
		default:
			// End:0x7C
			if(bUseSuper)
			{
				super.Notify(C, E);
			}
			return;
			break;
	}
}
