Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteWeapon.Charging.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0xB0
	if(NotDedOnServer())
	{
		RecordDetonateChargeTime();
		// End:0x35
		if(__NFUN_129__(Instigator.PressingFire()))
		{
			RecordChargeTime();
			ThrowIt();
			ClientThrowIt();
		}
		// End:0xB0
		if(__NFUN_177__(DetonateTime, Class'EDStuff.DynamiteProjectile'.default.DetonateTime))
		{
			bDetonateChargedTimeSaved = true;
			RecordChargeTime();
			Exp = __NFUN_278__(Class'EDStuff.DynamiteExplosion', self);
			Instigator.AmbientSound = none;
			P2AmmoInv(AmmoType).UseAmmoForShot();
			Instigator.Controller.bFire = 0;
			__NFUN_113__('Reloading');
		}
	}
	return;
}
