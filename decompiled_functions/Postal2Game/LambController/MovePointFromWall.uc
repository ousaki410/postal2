Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.MovePointFromWall'
function MovePointFromWall()
{
	local @NULL HitLocation;

	// End:0xB0
	if(__NFUN_181__(HitNormal.Z, float(0)))
	{
		minorNormal.X = HitNormal.X;
		minorNormal.Y = HitNormal.Y;
		minorNormal = __NFUN_226__(minorNormal);
		minorNormal = __NFUN_213__(__NFUN_186__(HitNormal.Z), minorNormal);
		HitNormal.Z = 0.0000000;
		HitNormal = __NFUN_215__(HitNormal, minorNormal);
		HitLocation = __NFUN_215__(HitLocation, __NFUN_213__(__NFUN_171__(1.3000000, usepawn.CollisionRadius), HitNormal));		
	}
	else
	{
		HitLocation = __NFUN_215__(HitLocation, __NFUN_213__(__NFUN_171__(1.3000000, usepawn.CollisionRadius), HitNormal));
	}
	return;
}
