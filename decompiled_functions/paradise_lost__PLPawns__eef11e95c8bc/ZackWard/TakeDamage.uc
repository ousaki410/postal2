Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWard.TakeDamage'
function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	// End:0xFA
	if(__NFUN_130__(__NFUN_152__(Health, 0), __NFUN_119__(LeftWeapon, none)))
	{
		LeftWeapon.DetachFromPawn(self);
		// End:0x77
		if(__NFUN_119__(BaseEquipment[0].WeaponClass, none))
		{
			LeftWeaponPickup = __NFUN_278__(BaseEquipment[0].WeaponClass.default.PickupClass);
		}
		// End:0xFA
		if(__NFUN_119__(LeftWeaponPickup, none))
		{
			LeftWeaponPickup.__NFUN_3970__(2);
			LeftWeaponPickup.Velocity = __NFUN_212__(__NFUN_252__(), float(512));
			LeftWeaponPickup.Velocity.Z = __NFUN_186__(LeftWeaponPickup.Velocity.Z);
			LeftWeaponRotation.Yaw = int(__NFUN_171__(__NFUN_195__(), 65535.0000000));
			LeftWeaponPickup.__NFUN_299__(LeftWeaponRotation);
		}
	}
	return;
}
