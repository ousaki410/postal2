Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.GaryHeadOrbit.PerformBounce'
function PerformBounce()
{
	local @NULL HitNormal;

	BounceRecoil(HitNormal);
	// End:0x9E
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		checkpoint = __NFUN_216__(Location, __NFUN_213__(float(100), HitNormal));
		stpt = Location;
		HitActor = __NFUN_277__(HitLocation, HitNorm, checkpoint, stpt, true);
		// End:0x9E
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic), __NFUN_119__(splatmakerclass, none)))
		{
			__NFUN_278__(splatmakerclass, self,, HitLocation, Rotator(HitNorm));
		}
	}
	return;
}
