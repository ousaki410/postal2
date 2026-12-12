Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.ScytheProjectile.MakePickup'
function MakePickup()
{
	local @NULL newmac;

	// End:0x125
	if(__NFUN_129__(bNoPickup))
	{
		newmac = __NFUN_278__(PickupClass, Owner,, Location);
		// End:0x125
		if(__NFUN_119__(newmac, none))
		{
			newmac.bRecordAfterPickup = false;
			UseMom = __NFUN_214__(Velocity, float(2));
			__NFUN_184__(UseMom.Z, __NFUN_171__(__NFUN_195__(), float(800)));
			UseMom = __NFUN_213__(float(100), UseMom);
			newmac.bAllowMovement = true;
			newmac.TakeDamage(1, Instigator, Location, UseMom, Class'Engine.DamageType');
			// End:0x125
			if(__NFUN_119__(ScythePickup(newmac), none))
			{
				ScythePickup(newmac).bForceSwitch = true;
				// End:0x125
				if(__NFUN_155__(BloodTextureIndex, 0))
				{
					ScythePickup(newmac).SavedBloodTextureIndex = BloodTextureIndex;
					ScythePickup(newmac).Skins[0] = Class'AWInventory.ScytheWeapon'.default.BloodTextures[__NFUN_147__(BloodTextureIndex, 1)];
				}
			}
		}
	}
	return;
}
