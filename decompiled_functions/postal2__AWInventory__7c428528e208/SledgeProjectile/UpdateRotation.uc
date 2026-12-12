Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeProjectile.UpdateRotation'
simulated function UpdateRotation()
{
	local @NULL Vel;

	__NFUN_299__(Rotator(__NFUN_211__(Velocity)));
	userot = Rotation;
	__NFUN_161__(userot.Yaw, 16386);
	__NFUN_299__(userot);
	// End:0x6D
	if(__NFUN_119__(WakeEffect, none))
	{
		__NFUN_162__(userot.Yaw, 2000);
		Vel = Vector(userot);
		WakeEffect.ChangeDirection(Vel);
	}
	return;
}
