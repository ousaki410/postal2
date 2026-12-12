Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShotGunProjectile.SetupShot'
function SetupShot()
{
	local @NULL Dir;

	FuzzedRotation.Roll = __NFUN_147__(__NFUN_146__(Rotation.Roll, 1024), __NFUN_167__(__NFUN_144__(1024, 2)));
	FuzzedRotation.Pitch = __NFUN_147__(__NFUN_146__(Rotation.Pitch, 1024), __NFUN_167__(__NFUN_144__(1024, 2)));
	FuzzedRotation.Yaw = __NFUN_147__(__NFUN_146__(Rotation.Yaw, 1024), __NFUN_167__(__NFUN_144__(1024, 2)));
	__NFUN_299__(FuzzedRotation);
	Dir = Vector(Rotation);
	Velocity = __NFUN_213__(speed, Dir);
	MakeSmokeTrail();
	RandSpin(StartSpinMag);
	return;
}
