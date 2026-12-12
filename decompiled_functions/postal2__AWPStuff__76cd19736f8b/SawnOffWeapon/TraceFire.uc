Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SawnOffWeapon.TraceFire'
function TraceFire()
{
	local float Accuracy;

	P2AmmoInv(AmmoType).UseAmmoForShot(float(ShotAmmoUse));
	// End:0x2D
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
	}
	i = 0;
	J0x34:

	// End:0x85 [Loop If]
	if(__NFUN_150__(i, ShotCountMaxForNotify))
	{
		// End:0x5E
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
		goto J0x34;
	}
	return;
}
