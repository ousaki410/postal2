Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ClipboardWeapon.SwapBackToHands'
function SwapBackToHands()
{
	local @NULL p2p;

	// End:0x90
	if(__NFUN_129__(bSwappedBack))
	{
		bSwappedBack = true;
		// End:0x90
		if(__NFUN_130__(P2AmmoInv(AmmoType).bReadyForUse, __NFUN_119__(Instigator, none)))
		{
			p2p = P2Player(Instigator.Controller);
			p2p.SetWeaponUseability(true, p2p.MyPawn.HandsClass);
			// End:0x90
			if(__NFUN_119__(p2p, none))
			{
				SetReadyForUse(false);
				__NFUN_113__('DownWeaponRemove');
			}
		}
	}
	return;
}
