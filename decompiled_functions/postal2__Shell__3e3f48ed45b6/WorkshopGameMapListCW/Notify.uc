Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameMapListCW.Notify'
function Notify()
{
	local @NULL C;

	super(UWindowDialogClientWindow).Notify(C, E);
	switch(E)
	{
		// End:0x63
		case 8:
			// End:0x60
			if(__NFUN_119__(WorkshopGameMapListPage(OwnerWindow).helparea, none))
			{
				WorkshopGameMapListPage(OwnerWindow).helparea.SetText(C.HelpText);
			}
			// End:0xE5
			break;
		// End:0xA3
		case 9:
			// End:0xA0
			if(__NFUN_119__(WorkshopGameMapListPage(OwnerWindow).helparea, none))
			{
				WorkshopGameMapListPage(OwnerWindow).helparea.SetText("");
			}
			// End:0xE5
			break;
		// End:0xE2
		case 2:
			switch(C)
			{
				// End:0xDC
				case MapListBox:
					SetMap(UMenuMapList(MapListBox.SelectedItem).MapName);
					// End:0xDF
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xE5
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
