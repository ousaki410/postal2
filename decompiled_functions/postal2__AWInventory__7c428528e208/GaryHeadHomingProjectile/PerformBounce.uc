Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadHomingProjectile.PerformBounce'
function PerformBounce()
{
	local @NULL HitNormal;

	// End:0xC2
	if(__NFUN_130__(__NFUN_119__(SeekTarget, none), __NFUN_129__(SeekTarget.bDeleteMe)))
	{
		BounceRecoil(HitNormal);
		// End:0xBF
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			checkpoint = __NFUN_216__(Location, __NFUN_213__(float(100), HitNormal));
			stpt = Location;
			HitActor = __NFUN_277__(HitLocation, HitNorm, checkpoint, stpt, true);
			// End:0xBF
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic), __NFUN_119__(splatmakerclass, none)))
			{
				__NFUN_278__(splatmakerclass, self,, HitLocation, Rotator(HitNorm));
			}
		}		
	}
	else
	{
		GenExplosion(Location, HitNormal, none);
	}
	return;
}
