Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.VomitProjectile.PerformBounce'
function PerformBounce()
{
	local @NULL HitNormal;

	Velocity = __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal)));
	// End:0xB9
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		checkpoint = __NFUN_216__(Location, __NFUN_213__(float(100), HitNormal));
		stpt = Location;
		HitActor = __NFUN_277__(HitLocation, HitNorm, checkpoint, stpt, true);
		// End:0xB9
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic), __NFUN_119__(splatmakerclass, none)))
		{
			__NFUN_278__(splatmakerclass, self,, HitLocation, Rotator(HitNorm));
		}
	}
	return;
}
