Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ClipboardWeapon.GiveTo'
function GiveTo()
{
	local @NULL Other;

	super.GiveTo(Other);
	// End:0x8B
	if(P2Pawn(Other).bPlayer)
	{
		p2p = P2Player(Other.Controller);
		// End:0x8B
		if(__NFUN_130__(__NFUN_119__(P2AmmoInv(AmmoType), none), P2AmmoInv(AmmoType).bReadyForUse))
		{
			p2p.SetWeaponUseability(false, p2p.MyPawn.HandsClass);
		}
	}
	return;
}
