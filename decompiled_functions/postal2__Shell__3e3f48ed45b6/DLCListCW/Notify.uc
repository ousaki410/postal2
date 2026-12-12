Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCListCW.Notify'
function Notify()
{
	local @NULL C;

	super(UMenuDialogClientWindow).Notify(C, E);
	switch(E)
	{
		// End:0x47
		case 8:
			// End:0x44
			if(__NFUN_119__(helparea, none))
			{
				helparea.SetText(C.HelpText);
			}
			// End:0x134
			break;
		// End:0x6B
		case 9:
			// End:0x68
			if(__NFUN_119__(helparea, none))
			{
				helparea.SetText("");
			}
			// End:0x134
			break;
		// End:0x101
		case 2:
			switch(C)
			{
				// End:0xB9
				case Exclude:
					SetMap(UMenuMapList(Exclude.SelectedItem).MapName);
					Include.ClearSelectedItem();
					RecalcDLCCost();
					// End:0xFE
					break;
				// End:0xFB
				case Include:
					SetMap(UMenuMapList(Include.SelectedItem).MapName);
					Exclude.ClearSelectedItem();
					RecalcDLCCost();
					// End:0xFE
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x134
			break;
		// End:0x106
		case 12:
		// End:0x131
		case 11:
			switch(C)
			{
				// End:0x11A
				case Exclude:
				// End:0x12B
				case Include:
					RecalcDLCCost();
					// End:0x12E
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x134
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
