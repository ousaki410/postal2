Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuOptions.Notify'
function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x42
		case 2:
			// End:0x3F
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x3C
					case CreditsChoice:
						GoToMenu(MenuCreditsClass);
						bHandled = true;
						// End:0x3F
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x45
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x03F! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x007! */
		// End:0x60
		if(__NFUN_129__(bHandled))
		{
			super.Notify(C, E);
		}
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x000! */
}
