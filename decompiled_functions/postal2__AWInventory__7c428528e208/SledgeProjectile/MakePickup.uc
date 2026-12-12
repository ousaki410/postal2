Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeProjectile.MakePickup'
function MakePickup()
{
	local @NULL newmac;

	// End:0x252
	if(__NFUN_129__(bNoPickup))
	{
		newmac = __NFUN_278__(PickupClass, Owner,, Location);
		// End:0xA3
		if(__NFUN_114__(newmac, none))
		{
			newloc = __NFUN_215__(__NFUN_212__(__NFUN_226__(Velocity), float(250)), Location);
			newmac = __NFUN_278__(PickupClass, Owner,, newloc);
			// End:0xA3
			if(__NFUN_114__(newmac, none))
			{
				newloc = __NFUN_215__(__NFUN_212__(__NFUN_226__(Velocity), float(500)), Location);
				newmac = __NFUN_278__(PickupClass, Owner,, newloc);
			}
		}
		// End:0x24F
		if(__NFUN_119__(newmac, none))
		{
			newmac.bRecordAfterPickup = false;
			UseMom = __NFUN_214__(Velocity, float(2));
			oldmom = UseMom;
			siderand = __NFUN_171__(1.0000000, __NFUN_195__());
			// End:0x133
			if(__NFUN_154__(__NFUN_167__(2), 0))
			{
				__NFUN_184__(UseMom.X, __NFUN_171__(siderand, oldmom.Y));
				__NFUN_184__(UseMom.Y, __NFUN_171__(__NFUN_169__(siderand), oldmom.X));				
			}
			else
			{
				__NFUN_184__(UseMom.X, __NFUN_171__(__NFUN_169__(siderand), oldmom.Y));
				__NFUN_184__(UseMom.Y, __NFUN_171__(siderand, oldmom.X));
			}
			__NFUN_184__(UseMom.Z, __NFUN_171__(__NFUN_195__(), float(800)));
			UseMom = __NFUN_213__(float(100), UseMom);
			newmac.bAllowMovement = true;
			newmac.TakeDamage(1, Instigator, Location, UseMom, Class'Engine.DamageType');
			// End:0x247
			if(__NFUN_119__(SledgePickup(newmac), none))
			{
				SledgePickup(newmac).bForceSwitch = true;
				// End:0x247
				if(__NFUN_155__(BloodTextureIndex, -1))
				{
					SledgePickup(newmac).SavedBloodTextureIndex = BloodTextureIndex;
					SledgePickup(newmac).Skins[1] = Class'AWInventory.SledgeWeapon'.default.BloodTextures[__NFUN_147__(BloodTextureIndex, 1)];
				}
			}
			bMadePickup = true;
		}		
	}
	else
	{
		bMadePickup = true;
	}
	return;
}
