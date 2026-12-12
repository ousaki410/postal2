Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PlagueProjectile.Flying.BlastOff'
function BlastOff()
{
	local @NULL Dir;

	Dir = Vector(Rotation);
	__NFUN_223__(Velocity, __NFUN_213__(BlastOffVelMag, Dir));
	Acceleration = __NFUN_213__(ForwardAccelerationMag, Dir);
	// End:0x63
	if(__NFUN_114__(Trail, none))
	{
		Trail = __NFUN_278__(Class'FX.RocketPlagueTrail', Owner,, Location);
		Trail.__NFUN_298__(self);
	}
	return;
}
