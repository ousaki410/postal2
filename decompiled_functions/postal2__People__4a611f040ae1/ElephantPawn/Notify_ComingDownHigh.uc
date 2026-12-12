Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.ElephantPawn.Notify_ComingDownHigh'
simulated function Notify_ComingDownHigh()
{
	local @NULL HitPos;

	HitPos = Location;
	Rot = Vector(Rotation);
	Rot.Z = 0.0000000;
	__NFUN_223__(HitPos, __NFUN_213__(__NFUN_171__(0.8000000, CollisionRadius), Rot));
	HitMomentum.X = Rot.X;
	HitMomentum.Y = Rot.Y;
	HitMomentum.Z = 0.5000000;
	__NFUN_221__(HitMomentum, float(80000));
	HurtThings(HitPos, HitMomentum, 180.0000000, 80.0000000);
	return;
}
