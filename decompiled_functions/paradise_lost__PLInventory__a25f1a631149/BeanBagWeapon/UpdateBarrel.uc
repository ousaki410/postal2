Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BeanBagWeapon.UpdateBarrel'
simulated function UpdateBarrel()
{
	local float dt;

	__NFUN_184__(BarrelRotation, __NFUN_172__(__NFUN_171__(__NFUN_171__(dt, 65535.0000000), 2.9500000), float(4)));
	// End:0x42
	if(__NFUN_177__(BarrelRotation, FinalRotation))
	{
		BarrelRotation = FinalRotation;
		bRotateBarrel = false;
	}
	R.Roll = int(BarrelRotation);
	SetBoneRotation('Bone_Barrel', R, 0, 1.0000000);
	return;
}
