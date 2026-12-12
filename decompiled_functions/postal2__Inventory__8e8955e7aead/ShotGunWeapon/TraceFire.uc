Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShotGunWeapon.TraceFire'
function TraceFire()
{
	local float Accuracy;

	P2AmmoInv(AmmoType).UseAmmoForShot();
	// End:0x26
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
	}
	i = 0;
	J0x2D:

	// End:0x7E [Loop If]
	if(__NFUN_150__(i, ShotCountMaxForNotify))
	{
		// End:0x57
		if(__NFUN_154__(i, 0))
		{
			bAllowAimAssist = default.bAllowAimAssist;			
		}
		else
		{
			bAllowAimAssist = false;
		}
		super(P2Weapon).TraceFire(Accuracy, YOffset, ZOffset);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2D;
	}
	return;
}
