Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.ElephantPawn.Notify_GoreRightFromStomp'
simulated function Notify_GoreRightFromStomp()
{
	local @NULL HitPos;

	HitPos = Location;
	Rot = Vector(Rotation);
	Rot.Z = 0.0000000;
	__NFUN_223__(HitPos, __NFUN_213__(CollisionRadius, Rot));
	__NFUN_185__(HitPos.X, __NFUN_171__(float(150), Rot.Y));
	__NFUN_184__(HitPos.Y, __NFUN_171__(float(150), Rot.X));
	HitMomentum.X = __NFUN_169__(Rot.Y);
	HitMomentum.Y = Rot.X;
	HitMomentum.Z = 0.5000000;
	__NFUN_221__(HitMomentum, float(50000));
	HurtThings(HitPos, HitMomentum, 150.0000000, 40.0000000);
	return;
}
