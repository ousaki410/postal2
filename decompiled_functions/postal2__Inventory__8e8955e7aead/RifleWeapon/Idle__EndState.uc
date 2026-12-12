Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.Idle.EndState'
simulated function EndState()
{
	bBlockZoomIn = false;
	// End:0x3F
	if(__NFUN_119__(MyTarget, none))
	{
		MyTarget.ClientSniperViewingMe(P2Pawn(Owner), false);
		MyTarget = none;
		TargetTime = 0.0000000;
	}
	Instigator.__NFUN_264__(SniperBreathing, 6, 0.0100000);
	super.EndState();
	return;
}
