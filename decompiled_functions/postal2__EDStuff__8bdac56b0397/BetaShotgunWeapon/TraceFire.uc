Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.TraceFire'
simulated function TraceFire()
{
	local float Accuracy;

	// End:0x12
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
	}
	// End:0x33
	if(__NFUN_154__(int(default.ReloadCount), 0))
	{
		P2AmmoInv(AmmoType).UseAmmoForShot();
	}
	i = 0;
	J0x3A:

	// End:0x68 [Loop If]
	if(__NFUN_150__(i, ShotCountMaxForNotify))
	{
		super(P2Weapon).TraceFire(TraceAccuracy, 0.0000000, 0.0000000);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3A;
	}
	return;
}
