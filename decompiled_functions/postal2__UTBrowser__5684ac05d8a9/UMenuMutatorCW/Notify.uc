Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorCW.Notify'
function Notify()
{
	local @NULL C;

	super(UBrowserPageWindow).Notify(C, E);
	switch(E)
	{
		// End:0x6F
		case 1:
			switch(C)
			{
				// End:0x4D
				case KeepCheck:
					BotmatchParent.bKeepMutators = KeepCheck.bChecked;
					// End:0x6C
					break;
				// End:0x58
				case Exclude:
					// End:0x6C
					break;
				// End:0x69
				case Include:
					SaveConfigs();
					// End:0x6C
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xF4
			break;
		// End:0xF1
		case 2:
			switch(C)
			{
				// End:0xB3
				case Exclude:
					SetDescription(UMenuMutatorList(UWindowListBox(C).SelectedItem));
					Include.ClearSelectedItem();
					// End:0xEE
					break;
				// End:0xEB
				case Include:
					SetDescription(UMenuMutatorList(UWindowListBox(C).SelectedItem));
					Exclude.ClearSelectedItem();
					// End:0xEE
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xF4
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
