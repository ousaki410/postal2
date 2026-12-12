Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.Notify_BackKick'
simulated function Notify_BackKick()
{
	local @NULL HitPos;

	HitPos = Location;
	Rot = Vector(Rotation);
	Rot.Z = 0.0000000;
	__NFUN_224__(HitPos, __NFUN_213__(__NFUN_171__(0.8000000, CollisionRadius), Rot));
	HitMomentum.X = __NFUN_169__(Rot.X);
	HitMomentum.Y = __NFUN_169__(Rot.Y);
	HitMomentum.Z = 0.5000000;
	__NFUN_221__(HitMomentum, float(1000));
	HurtThings(HitPos, HitMomentum, 180.0000000, 50.0000000);
	return;
}
