Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BouncyProjectile.PostBeginPlay'
simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x98
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		Velocity = __NFUN_212__(__NFUN_252__(), speed);
		// End:0x4E
		if(__NFUN_176__(Velocity.Z, float(0)))
		{
			Velocity.Z = __NFUN_169__(Velocity.Z);
		}
		__NFUN_184__(Velocity.Z, TossZ);
		RotationRate.Pitch = __NFUN_167__(RotationRate.Yaw);
		RotationRate.Roll = __NFUN_167__(RotationRate.Yaw);
		LifeSpan = 10.0000000;
	}
	return;
}
