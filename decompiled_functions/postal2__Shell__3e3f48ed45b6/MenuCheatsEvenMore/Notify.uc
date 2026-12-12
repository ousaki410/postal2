Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuCheatsEvenMore.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x263
		case 2:
			// End:0x260
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x3F
					case BackChoice:
						GoBack();
						// End:0x260
						break;
					// End:0x64
					case CheatsChoice[0]:
						GetPlayerOwner().ConsoleCommand(CheatsText[0]);
						// End:0x260
						break;
					// End:0x89
					case CheatsChoice[1]:
						GetPlayerOwner().ConsoleCommand(CheatsText[1]);
						// End:0x260
						break;
					// End:0xB0
					case CheatsChoice[2]:
						GetPlayerOwner().ConsoleCommand(CheatsText[2]);
						// End:0x260
						break;
					// End:0xD7
					case CheatsChoice[3]:
						GetPlayerOwner().ConsoleCommand(CheatsText[3]);
						// End:0x260
						break;
					// End:0xFE
					case CheatsChoice[4]:
						GetPlayerOwner().ConsoleCommand(CheatsText[4]);
						// End:0x260
						break;
					// End:0x125
					case CheatsChoice[5]:
						GetPlayerOwner().ConsoleCommand(CheatsText[5]);
						// End:0x260
						break;
					// End:0x14C
					case CheatsChoice[6]:
						GetPlayerOwner().ConsoleCommand(CheatsText[6]);
						// End:0x260
						break;
					// End:0x173
					case CheatsChoice[7]:
						GetPlayerOwner().ConsoleCommand(CheatsText[7]);
						// End:0x260
						break;
					// End:0x19A
					case CheatsChoice[8]:
						GetPlayerOwner().ConsoleCommand(CheatsText[8]);
						// End:0x260
						break;
					// End:0x1C1
					case CheatsChoice[9]:
						GetPlayerOwner().ConsoleCommand(CheatsText[9]);
						// End:0x260
						break;
					// End:0x1E8
					case CheatsChoice[10]:
						GetPlayerOwner().ConsoleCommand(CheatsText[10]);
						// End:0x260
						break;
					// End:0x20F
					case CheatsChoice[11]:
						GetPlayerOwner().ConsoleCommand(CheatsText[11]);
						// End:0x260
						break;
					// End:0x236
					case CheatsChoice[12]:
						GetPlayerOwner().ConsoleCommand(CheatsText[12]);
						// End:0x260
						break;
					// End:0x25D
					case CheatsChoice[13]:
						GetPlayerOwner().ConsoleCommand(CheatsText[13]);
						// End:0x260
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x266
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x260! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
