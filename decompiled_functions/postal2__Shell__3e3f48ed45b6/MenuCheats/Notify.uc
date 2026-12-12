Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuCheats.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x363
		case 2:
			// End:0x360
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x44
					case NextChoice:
						GoToMenu(Class'Shell.MenuCheatsMore');
						// End:0x360
						break;
					// End:0x55
					case BackChoice:
						GoBack();
						// End:0x360
						break;
					// End:0x7A
					case CheatsChoice[0]:
						GetPlayerOwner().ConsoleCommand(CheatsText[0]);
						// End:0x360
						break;
					// End:0x9F
					case CheatsChoice[1]:
						GetPlayerOwner().ConsoleCommand(CheatsText[1]);
						// End:0x360
						break;
					// End:0xC6
					case CheatsChoice[2]:
						GetPlayerOwner().ConsoleCommand(CheatsText[2]);
						// End:0x360
						break;
					// End:0xED
					case CheatsChoice[3]:
						GetPlayerOwner().ConsoleCommand(CheatsText[3]);
						// End:0x360
						break;
					// End:0x114
					case CheatsChoice[4]:
						GetPlayerOwner().ConsoleCommand(CheatsText[4]);
						// End:0x360
						break;
					// End:0x13B
					case CheatsChoice[5]:
						GetPlayerOwner().ConsoleCommand(CheatsText[5]);
						// End:0x360
						break;
					// End:0x162
					case CheatsChoice[6]:
						GetPlayerOwner().ConsoleCommand(CheatsText[6]);
						// End:0x360
						break;
					// End:0x189
					case CheatsChoice[7]:
						GetPlayerOwner().ConsoleCommand(CheatsText[7]);
						// End:0x360
						break;
					// End:0x1B0
					case CheatsChoice[8]:
						GetPlayerOwner().ConsoleCommand(CheatsText[8]);
						// End:0x360
						break;
					// End:0x1D7
					case CheatsChoice[9]:
						GetPlayerOwner().ConsoleCommand(CheatsText[9]);
						// End:0x360
						break;
					// End:0x1FE
					case CheatsChoice[10]:
						GetPlayerOwner().ConsoleCommand(CheatsText[10]);
						// End:0x360
						break;
					// End:0x225
					case CheatsChoice[11]:
						GetPlayerOwner().ConsoleCommand(CheatsText[11]);
						// End:0x360
						break;
					// End:0x24C
					case CheatsChoice[12]:
						GetPlayerOwner().ConsoleCommand(CheatsText[12]);
						// End:0x360
						break;
					// End:0x273
					case CheatsChoice[13]:
						GetPlayerOwner().ConsoleCommand(CheatsText[13]);
						// End:0x360
						break;
					// End:0x29A
					case CheatsChoice[14]:
						GetPlayerOwner().ConsoleCommand(CheatsText[14]);
						// End:0x360
						break;
					// End:0x2C1
					case CheatsChoice[15]:
						GetPlayerOwner().ConsoleCommand(CheatsText[15]);
						// End:0x360
						break;
					// End:0x2E8
					case CheatsChoice[16]:
						GetPlayerOwner().ConsoleCommand(CheatsText[16]);
						// End:0x360
						break;
					// End:0x30F
					case CheatsChoice[17]:
						GetPlayerOwner().ConsoleCommand(CheatsText[17]);
						// End:0x360
						break;
					// End:0x336
					case CheatsChoice[18]:
						GetPlayerOwner().ConsoleCommand(CheatsText[18]);
						// End:0x360
						break;
					// End:0x35D
					case CheatsChoice[19]:
						GetPlayerOwner().ConsoleCommand(CheatsText[19]);
						// End:0x360
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x366
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x360! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
