Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWGary.Dissolving.MakeDissolvePuddle'
function MakeDissolvePuddle()
{
	local @NULL Loc;

	endpt = Loc;
	__NFUN_185__(endpt.Z, default.CollisionHeight);
	HitActor = __NFUN_277__(HitLocation, HitNormal, endpt, Loc, true);
	// End:0x64
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic))
	{
		Loc = HitLocation;
	}
	dissolver = __NFUN_278__(dissolveclass, self,, Loc);
	dissolver.__NFUN_280__(DissolveTime, false);
	return;
}
