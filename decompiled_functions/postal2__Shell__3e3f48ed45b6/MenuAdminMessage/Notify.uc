Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminMessage.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x3A
		case 7:
			switch(C)
			{
				// End:0x34
				case MessageControl:
					AdminSay();
					// End:0x37
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x7C
			break;
		// End:0x79
		case 2:
			// End:0x76
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x62
					case SayChoice:
						AdminSay();
						// End:0x76
						break;
					// End:0x73
					case BackChoice:
						GoBack();
						// End:0x76
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x7C
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x076! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x03A! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
