Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMapListCW.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x47
		case 8:
			// End:0x44
			if(__NFUN_119__(helparea, none))
			{
				helparea.SetText(C.HelpText);
			}
			// End:0xF8
			break;
		// End:0x6B
		case 9:
			// End:0x68
			if(__NFUN_119__(helparea, none))
			{
				helparea.SetText("");
			}
			// End:0xF8
			break;
		// End:0xF5
		case 2:
			switch(C)
			{
				// End:0xB3
				case Exclude:
					SetMap(UMenuMapList(Exclude.SelectedItem).MapName);
					Include.ClearSelectedItem();
					// End:0xF2
					break;
				// End:0xEF
				case Include:
					SetMap(UMenuMapList(Include.SelectedItem).MapName);
					Exclude.ClearSelectedItem();
					// End:0xF2
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xF8
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
