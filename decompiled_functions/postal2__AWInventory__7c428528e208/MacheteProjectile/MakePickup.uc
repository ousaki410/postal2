Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.MakePickup'
function MakePickup()
{
	local @NULL newmac;

	// End:0x26
	if(__NFUN_130__(bLudicrousMachete, __NFUN_129__(PersonPawn(Instigator).bPlayer)))
	{
		return;
	}
	newmac = __NFUN_278__(PickupClass, Owner,, Location);
	// End:0x140
	if(__NFUN_119__(newmac, none))
	{
		newmac.bRecordAfterPickup = false;
		UseMom = Velocity;
		__NFUN_184__(UseMom.Z, __NFUN_171__(__NFUN_195__(), float(500)));
		UseMom = __NFUN_213__(float(100), UseMom);
		newmac.bAllowMovement = true;
		newmac.TakeDamage(1, Instigator, Location, UseMom, Class'Engine.DamageType');
		// End:0x140
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(P2Player(Instigator.Controller), none)), __NFUN_119__(MacheteWeapon(Instigator.Weapon), none)), Instigator.Weapon.__NFUN_281__('WaitingOnBlade')))
		{
			P2Player(Instigator.Controller).NextWeapon();
		}
	}
	return;
}
