Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherProjectile.SetupShot'
function SetupShot()
{
	local float ChargeTime;

	Dir = Vector(Rotation);
	LifeSpan = __NFUN_174__(__NFUN_174__(ChargeTime, DefaultFuelTime), FallAfterNoFuelTime);
	Velocity = __NFUN_213__(speed, Dir);
	__NFUN_184__(Velocity.Z, TossZ);
	return;
}
