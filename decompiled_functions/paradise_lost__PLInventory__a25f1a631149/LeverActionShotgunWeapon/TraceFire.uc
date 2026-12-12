Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.LeverActionShotgunWeapon.TraceFire'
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
