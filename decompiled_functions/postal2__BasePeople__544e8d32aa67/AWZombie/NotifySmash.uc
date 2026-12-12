Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.NotifySmash'
function NotifySmash()
{
	local @NULL HitPos;

	// End:0xC3
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		HitPos = Location;
		Rot = Vector(Rotation);
		Rot.Z = 0.0000000;
		__NFUN_223__(HitPos, __NFUN_213__(__NFUN_171__(0.8000000, CollisionRadius), Rot));
		HitMomentum.X = __NFUN_169__(Rot.X);
		HitMomentum.Y = __NFUN_169__(Rot.Y);
		HitMomentum.Z = 0.0000000;
		__NFUN_221__(HitMomentum, float(110));
		ZHurtThings(HitPos, HitMomentum, 140.0000000, 30.0000000, BigSmashDamage, true);
	}
	return;
}
