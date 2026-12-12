Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuGameMode.Notify'
function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0xB0
		case 2:
			// End:0xAD
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x4A
					case PLChoice:
						SetSingleplayer();
						GotoStartMenu(Class'PLShell.PLMenuStart');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0x6E
					case TWPChoice:
						SetSingleplayer();
						GotoStartMenu(Class'PLShell.PLMenuStart_TwoWeeks');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0x8C
					case CustomDifficultyChoice:
						GoToMenu(Class'PLShell.PLMenuSeekrit');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0xAA
					case BaseGameChoice:
						GoToMenu(Class'PLShell.PLMenuGameModeToo');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0xB3
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x0AD! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x00F! */
		// End:0xCC
		if(bUseSuper)
		{
			super.Notify(C, E);
		}
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x008! */
}
