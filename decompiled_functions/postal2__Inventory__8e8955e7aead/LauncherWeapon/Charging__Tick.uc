Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.Charging.Tick'
simulated function Tick()
{
	local float DeltaTime;

	ReduceAmmo(DeltaTime);
	// End:0xE1
	if(NotDedOnServer())
	{
		// End:0x75
		if(__NFUN_132__(__NFUN_130__(__NFUN_130__(bDualWielding, __NFUN_119__(LeftWeapon, none)), __NFUN_129__(Instigator.PressingAltFire())), __NFUN_130__(__NFUN_119__(RightWeapon, none), __NFUN_129__(Instigator.PressingFire()))))
		{
			RecordChargeTime();
			ShootIt();
			ClientShootIt();
		}
		// End:0x8D
		if(__NFUN_132__(bDualWielding, __NFUN_119__(RightWeapon, none)))
		{
			return;
		}
		// End:0xE1
		if(__NFUN_132__(__NFUN_130__(__NFUN_129__(bAltFiring), __NFUN_129__(Instigator.PressingFire())), __NFUN_130__(bAltFiring, __NFUN_129__(Instigator.PressingAltFire()))))
		{
			RecordChargeTime();
			ShootIt();
			ClientShootIt();
		}
	}
	return;
}
