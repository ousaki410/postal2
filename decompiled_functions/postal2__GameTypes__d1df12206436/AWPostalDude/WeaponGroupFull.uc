Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.WeaponGroupFull'
function WeaponGroupFull()
{
	local Class InvType;

	WGroup = int(InvType.default.InventoryGroup);
	MaxAllowed = int(MaxAllowedList[WGroup]);
	// End:0x1CE
	if(__NFUN_151__(MaxAllowed, 0))
	{
		Inv = Inventory;
		J0x3F:

		// End:0x1B6 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0x186
			if(__NFUN_119__(P2Weapon(Inv), none))
			{
				p2weap = P2Weapon(Inv);
				// End:0x84
				if(__NFUN_114__(p2weap.Class, InvType))
				{
					return false;
				}
				// End:0x186
				if(__NFUN_154__(int(p2weap.InventoryGroup), WGroup))
				{
					// End:0x122
					if(__NFUN_129__(p2weap.HasAmmo()))
					{
						// End:0xDE
						if(p2weap.bThrownByFiring)
						{
							DeleteInventory(p2weap);
							p2weap.__NFUN_279__();							
						}
						else
						{
							// End:0x11F
							if(__NFUN_132__(__NFUN_129__(P2AmmoInv(p2weap.AmmoType).HasAmmoStrict()), p2weap.bReloadableWeapon))
							{
								TossEmptyWeapon(p2weap);
							}
						}						
					}
					else
					{
						__NFUN_165__(WCount);
					}
					// End:0x186
					if(p2weap.HasAmmo())
					{
						i = 0;
						J0x142:

						// End:0x186 [Loop If]
						if(__NFUN_150__(i, BaseEquipment.Length))
						{
							// End:0x17C
							if(__NFUN_114__(p2weap.Class, BaseEquipment[i].WeaponClass))
							{
								__NFUN_166__(WCount);
							}
							__NFUN_165__(i);
							// [Loop Continue]
							goto J0x142;
						}
					}
				}
			}
			__NFUN_165__(LoopCount);
			// End:0x19F
			if(__NFUN_151__(LoopCount, 5000))
			{
				// [Explicit Break]
				goto J0x1B6;
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x3F;
		}
		J0x1B6:

		MaxCount = MaxAllowed;
		return __NFUN_153__(WCount, MaxAllowed);
	}
	return false;
	return;
}
