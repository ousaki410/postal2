Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.CheckWaterJump'
function CheckWaterJump()
{
	local @NULL WallNormal;

	checkpoint = Vector(Rotation);
	checkpoint.Z = 0.0000000;
	checkNorm = __NFUN_226__(checkpoint);
	checkpoint = __NFUN_215__(Location, __NFUN_213__(CollisionRadius, checkNorm));
	Extent = __NFUN_213__(CollisionRadius, vect(1.0000000, 1.0000000, 0.0000000));
	Extent.Z = CollisionHeight;
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, Location, true, Extent);
	// End:0x12E
	if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_114__(Pawn(HitActor), none)))
	{
		WallNormal = __NFUN_213__(float(-1), HitNormal);
		Start = Location;
		__NFUN_184__(Start.Z, __NFUN_171__(1.1000000, 35.0000000));
		checkpoint = __NFUN_215__(Start, __NFUN_213__(__NFUN_171__(float(2), CollisionRadius), checkNorm));
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, Start, true);
		// End:0x12E
		if(__NFUN_114__(HitActor, none))
		{
			return true;
		}
	}
	return false;
	return;
}
