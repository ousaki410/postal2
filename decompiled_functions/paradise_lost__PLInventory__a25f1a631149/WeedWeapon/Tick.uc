Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.Tick'
event Tick()
{
	local float dt;

	// End:0x55
	if(__NFUN_177__(BladeRotationRate, 8192.0000000))
	{
		DeltaSpeed = __NFUN_172__(__NFUN_171__(dt, __NFUN_175__(327680.0000000, 8192.0000000)), SpinDownTime);
		__NFUN_185__(BladeRotationRate, DeltaSpeed);
		// End:0x55
		if(__NFUN_176__(BladeRotationRate, 8192.0000000))
		{
			BladeRotationRate = 8192.0000000;
		}
	}
	BladeRotation = __NFUN_173__(__NFUN_175__(BladeRotation, __NFUN_171__(BladeRotationRate, dt)), float(65536));
	R.Yaw = int(BladeRotation);
	SetBoneRotation('attachment_saw', R, 0, 1.0000000);
	return;
}
