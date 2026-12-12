Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ClipboardWeapon.NormalFire.AnimEnd'
function AnimEnd()
{
	local int Channel;

	// End:0x64
	if(bAltFiring)
	{
		bAltFiring = false;
		p2p = P2Player(Instigator.Controller);
		// End:0x64
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_154__(AskingState, 3)))
		{
			p2p.DudeTakeDonationMoney(PendingMoney, bMoneyGoesToCharity);
			PendingMoney = 0;
		}
	}
	super.AnimEnd(Channel);
	return;
}
