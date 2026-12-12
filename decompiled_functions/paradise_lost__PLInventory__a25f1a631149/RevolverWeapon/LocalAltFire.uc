Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.LocalAltFire'
simulated function LocalAltFire()
{
	// End:0x1E
	if(__NFUN_119__(MuzzleSmokeEmitter, none))
	{
		MuzzleSmokeEmitter.__NFUN_279__();
		MuzzleSmokeEmitter = none;
	}
	super(P2Weapon).LocalAltFire();
	return;
}
