Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BeanBagWeapon.RotateBarrel'
simulated function RotateBarrel()
{
	__NFUN_184__(FinalRotation, __NFUN_172__(65535.0000000, float(4)));
	// End:0x39
	if(__NFUN_179__(FinalRotation, 65535.0000000))
	{
		__NFUN_185__(FinalRotation, 65535.0000000);
		__NFUN_185__(BarrelRotation, 65535.0000000);
	}
	bRotateBarrel = true;
	return;
}
