Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopMapListCW.Notify'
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
			// End:0xBC
			break;
		// End:0x6B
		case 9:
			// End:0x68
			if(__NFUN_119__(helparea, none))
			{
				helparea.SetText("");
			}
			// End:0xBC
			break;
		// End:0xB9
		case 2:
			switch(C)
			{
				// End:0xB3
				case Exclude:
					SetMap(UMenuMapList(Exclude.SelectedItem).MapName);
					Include.ClearSelectedItem();
					// End:0xB6
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xBC
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
