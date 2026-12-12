Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.FixOldAmmo'
function FixOldAmmo()
{
	local Class OldAmmoClass;

	// End:0x12
	if(__NFUN_114__(Pawn(Owner), none))
	{
		return;
	}
	// End:0x2B5
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_114__(AmmoName, NewAmmoClass)))
	{
		OldAmmoType = Ammunition(Pawn(Owner).FindInventoryType(OldAmmoClass));
		NewAmmoType = Ammunition(Pawn(Owner).FindInventoryType(NewAmmoClass));
		// End:0x2B5
		if(__NFUN_119__(OldAmmoType, none))
		{
			OldAmmoAmount = OldAmmoType.AmmoAmount;
			__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "Old ammo:"), string(OldAmmoAmount)));
			__NFUN_231__(__NFUN_168__(string(self), "Changing to new ammo type..."));
			// End:0x144
			if(__NFUN_114__(NewAmmoType, none))
			{
				__NFUN_231__(__NFUN_168__(string(self), "Spawning new ammo type"));
				AmmoType.__NFUN_279__();
				AmmoType = none;
				AmmoType = __NFUN_278__(NewAmmoClass);
				Pawn(Owner).AddInventory(AmmoType);
				CreatedNewAmmoType = true;				
			}
			else
			{
				__NFUN_231__(__NFUN_168__(string(self), "Found existing new ammo type"));
				AmmoType = NewAmmoType;
			}
			// End:0x1A3
			if(__NFUN_151__(OldAmmoAmount, NewAmmoClass.default.MaxAmmo))
			{
				NewAmmoAmount = NewAmmoClass.default.MaxAmmo;				
			}
			else
			{
				NewAmmoAmount = OldAmmoAmount;
			}
			GiveAmmo = __NFUN_249__(NewAmmoAmount, NewAmmoClass.default.MaxAmmo);
			// End:0x20D
			if(CreatedNewAmmoType)
			{
				AmmoType.AmmoAmount = GiveAmmo;
				__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "New ammo:"), string(AmmoType.AmmoAmount)));				
			}
			else
			{
				// End:0x2A5
				if(__NFUN_150__(AmmoType.AmmoAmount, NewAmmoClass.default.MaxAmmo))
				{
					__NFUN_161__(AmmoType.AmmoAmount, GiveAmmo);
					// End:0x281
					if(__NFUN_151__(AmmoType.AmmoAmount, NewAmmoClass.default.MaxAmmo))
					{
						AmmoType.AmmoAmount = NewAmmoClass.default.MaxAmmo;
					}
					__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "New ammo:"), string(AmmoType.AmmoAmount)));
				}
			}
			AmmoType.__NFUN_113__('None');
		}
	}
	return;
}
