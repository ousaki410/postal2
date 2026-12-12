Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuCheats.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x1DD
		case 2:
			// End:0x1DA
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x44
					case NextChoice:
						GoToMenu(MenuMoreCheatsClass);
						// End:0x1DA
						break;
					// End:0x55
					case BackChoice:
						GoBack();
						// End:0x1DA
						break;
					// End:0x7A
					case CheatsChoice[0]:
						GetPlayerOwner().ConsoleCommand(CheatsText[0]);
						// End:0x1DA
						break;
					// End:0x9F
					case CheatsChoice[1]:
						GetPlayerOwner().ConsoleCommand(CheatsText[1]);
						// End:0x1DA
						break;
					// End:0xC6
					case CheatsChoice[2]:
						GetPlayerOwner().ConsoleCommand(CheatsText[2]);
						// End:0x1DA
						break;
					// End:0xED
					case CheatsChoice[3]:
						GetPlayerOwner().ConsoleCommand(CheatsText[3]);
						// End:0x1DA
						break;
					// End:0x114
					case CheatsChoice[4]:
						GetPlayerOwner().ConsoleCommand(CheatsText[4]);
						// End:0x1DA
						break;
					// End:0x13B
					case CheatsChoice[5]:
						GetPlayerOwner().ConsoleCommand(CheatsText[5]);
						// End:0x1DA
						break;
					// End:0x162
					case CheatsChoice[6]:
						GetPlayerOwner().ConsoleCommand(CheatsText[6]);
						// End:0x1DA
						break;
					// End:0x189
					case CheatsChoice[7]:
						GetPlayerOwner().ConsoleCommand(CheatsText[7]);
						// End:0x1DA
						break;
					// End:0x1B0
					case CheatsChoice[8]:
						GetPlayerOwner().ConsoleCommand(CheatsText[8]);
						// End:0x1DA
						break;
					// End:0x1D7
					case CheatsChoice[9]:
						GetPlayerOwner().ConsoleCommand(CheatsText[9]);
						// End:0x1DA
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x1E0
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x1DA! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
