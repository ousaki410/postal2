Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.MouseClick'
function MouseClick()
{
	// End:0x1F
	if(__NFUN_151__(SelectedLeftArrow, -1))
	{
		ScrollRow(SelectedLeftArrow, -1);
	}
	// End:0x3A
	if(__NFUN_151__(SelectedRightArrow, -1))
	{
		ScrollRow(SelectedRightArrow, 1);
	}
	// End:0xDC
	if(__NFUN_151__(SelectedItem, -1))
	{
		PlayerOwner.Pawn.SelectedItem = Powerups(DisplayItems[SelectedItem].Inv);
		PlayerOwner.InvChanged();
		// End:0xC4
		if(__NFUN_150__(int(PlayerOwner.Role), int(ROLE_Authority)))
		{
			PlayerOwner.ServerOnSelectedItem(PlayerOwner.Pawn.SelectedItem);
		}
		GetSoundActor().__NFUN_264__(InventorySelectSound);
		HideMenu();
	}
	return;
}
