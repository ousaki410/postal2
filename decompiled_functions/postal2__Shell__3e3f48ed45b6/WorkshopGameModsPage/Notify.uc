Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameModsPage.Notify'
function Notify()
{
	local @NULL C;

	super(UBrowserPageWindow).Notify(C, E);
	switch(E)
	{
		// End:0xA4
		case 1:
			switch(C)
			{
				// End:0x82
				case KeepCheck:
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Shell.WorkshopStartGameCW bKeepMutators"), string(KeepCheck.bChecked)));
					// End:0xA1
					break;
				// End:0x8D
				case Exclude:
					// End:0xA1
					break;
				// End:0x9E
				case Include:
					SaveConfigs();
					// End:0xA1
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x150
			break;
		// End:0x126
		case 2:
			switch(C)
			{
				// End:0xE8
				case Exclude:
					SetDescription(UMenuMutatorList(UWindowListBox(C).SelectedItem));
					Include.ClearSelectedItem();
					// End:0x123
					break;
				// End:0x120
				case Include:
					SetDescription(UMenuMutatorList(UWindowListBox(C).SelectedItem));
					Exclude.ClearSelectedItem();
					// End:0x123
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x150
			break;
		// End:0x13E
		case 12:
			OnMouseList = UMenuMutatorListBox(C);
			// End:0x150
			break;
		// End:0x14D
		case 9:
			OnMouseList = none;
			// End:0x150
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
