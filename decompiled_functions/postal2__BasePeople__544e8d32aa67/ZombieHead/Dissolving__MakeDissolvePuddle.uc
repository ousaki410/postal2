Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ZombieHead.Dissolving.MakeDissolvePuddle'
function MakeDissolvePuddle()
{
	local @NULL Loc;

	endpt = Loc;
	__NFUN_185__(endpt.Z, __NFUN_171__(float(2), default.CollisionHeight));
	HitActor = __NFUN_277__(HitLocation, HitNormal, endpt, Loc, true);
	// End:0x6A
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
	{
		Loc = HitLocation;
	}
	dissolver = __NFUN_278__(dissolveclass, self,, Loc);
	dissolver.__NFUN_280__(DissolveTime, false);
	return;
}
