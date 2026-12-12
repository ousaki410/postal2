Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShockerAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x4C
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), Other.bStatic))
	{
		Instigator.PlayOwnedSound(ShockerHit, 1, 1.0000000);
	}
	// End:0x115
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		Instigator.PlayOwnedSound(ShockerHit, 1, 1.0000000);
		Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), DamageTypeInflicted);
		// End:0x115
		if(__NFUN_130__(__NFUN_119__(ShockerWeapon(Pawn(Owner).Weapon), none), __NFUN_119__(Pawn(Other), none)))
		{
			ShockerWeapon(Pawn(Owner).Weapon).MakePawnLightning(Pawn(Other));
		}
	}
	return;
}
