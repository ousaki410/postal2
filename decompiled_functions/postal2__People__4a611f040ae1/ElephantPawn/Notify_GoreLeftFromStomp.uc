Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.ElephantPawn.Notify_GoreLeftFromStomp'
simulated function Notify_GoreLeftFromStomp()
{
	local @NULL HitPos;

	HitPos = Location;
	Rot = Vector(Rotation);
	Rot.Z = 0.0000000;
	__NFUN_223__(HitPos, __NFUN_213__(CollisionRadius, Rot));
	__NFUN_184__(HitPos.X, __NFUN_171__(float(120), Rot.Y));
	__NFUN_185__(HitPos.Y, __NFUN_171__(float(120), Rot.X));
	__NFUN_184__(HitPos.Z, float(50));
	HitMomentum.X = Rot.Y;
	HitMomentum.Y = __NFUN_169__(Rot.X);
	HitMomentum.Z = 0.5000000;
	__NFUN_221__(HitMomentum, float(40000));
	HurtThings(HitPos, HitMomentum, 120.0000000, 30.0000000);
	return;
}
