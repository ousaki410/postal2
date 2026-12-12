Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuCheatsMore.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x1C7
		case 2:
			// End:0x1C4
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x3F
					case BackChoice:
						GoBack();
						// End:0x1C4
						break;
					// End:0x64
					case CheatsChoice[0]:
						GetPlayerOwner().ConsoleCommand(CheatsText[0]);
						// End:0x1C4
						break;
					// End:0x89
					case CheatsChoice[1]:
						GetPlayerOwner().ConsoleCommand(CheatsText[1]);
						// End:0x1C4
						break;
					// End:0xB0
					case CheatsChoice[2]:
						GetPlayerOwner().ConsoleCommand(CheatsText[2]);
						// End:0x1C4
						break;
					// End:0xD7
					case CheatsChoice[3]:
						GetPlayerOwner().ConsoleCommand(CheatsText[3]);
						// End:0x1C4
						break;
					// End:0xFE
					case CheatsChoice[4]:
						GetPlayerOwner().ConsoleCommand(CheatsText[4]);
						// End:0x1C4
						break;
					// End:0x125
					case CheatsChoice[5]:
						GetPlayerOwner().ConsoleCommand(CheatsText[5]);
						// End:0x1C4
						break;
					// End:0x14C
					case CheatsChoice[6]:
						GetPlayerOwner().ConsoleCommand(CheatsText[6]);
						// End:0x1C4
						break;
					// End:0x173
					case CheatsChoice[7]:
						GetPlayerOwner().ConsoleCommand(CheatsText[7]);
						// End:0x1C4
						break;
					// End:0x19A
					case CheatsChoice[8]:
						GetPlayerOwner().ConsoleCommand(CheatsText[8]);
						// End:0x1C4
						break;
					// End:0x1C1
					case CheatsChoice[9]:
						GetPlayerOwner().ConsoleCommand(CheatsText[9]);
						// End:0x1C4
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x1CA
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x1C4! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
