Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.MotherboardInstallPoint.Touch'
function Touch()
{
	local @NULL Other;

	// End:0xD9
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bInstalled), __NFUN_119__(Pawn(Other), none)), __NFUN_119__(P2Player(Pawn(Other).Controller), none)))
	{
		p2p = P2Player(Pawn(Other).Controller);
		p2p.SwitchToThisPowerup(int(Class'PLInventory.MotherboardInv'.default.InventoryGroup), int(Class'PLInventory.MotherboardInv'.default.GroupOffset));
		// End:0xD9
		if(__NFUN_119__(MotherboardInv(Pawn(Other).SelectedItem), none))
		{
			MotherboardInv(Pawn(Other).SelectedItem).RefreshHints();
			p2p.UpdateHudInvHints();
		}
	}
	return;
}
