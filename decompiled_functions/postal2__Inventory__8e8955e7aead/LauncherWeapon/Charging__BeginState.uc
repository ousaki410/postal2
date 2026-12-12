Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.Charging.BeginState'
simulated function BeginState()
{
	super.BeginState();
	bSeeking = false;
	ChargeStartAmmo = float(AmmoType.AmmoAmount);
	AmmoRemainder = 1.0000000;
	P2AmmoInv(AmmoType).UseAmmoForShot(InitialAmmoCost);
	// End:0x94
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		// End:0x94
		if(__NFUN_152__(AmmoType.AmmoAmount, 0))
		{
			AmmoType.AmmoAmount = 0;
			RecordChargeTime();
			__NFUN_113__('ChargingNoAmmo');
			ClientGotoState('ChargingNoAmmo');
		}
	}
	Instigator.__NFUN_264__(FuelingSound, 1, 1.0000000);
	return;
}
