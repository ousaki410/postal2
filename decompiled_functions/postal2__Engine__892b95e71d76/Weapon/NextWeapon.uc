Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.NextWeapon'
simulated function NextWeapon()
{
	local @NULL CurrentChoice;

	// End:0x187
	if(AmmoType.HasAmmo())
	{
		// End:0x32
		if(__NFUN_114__(CurrentChoice, none))
		{
			// End:0x2F
			if(__NFUN_119__(CurrentWeapon, self))
			{
				CurrentChoice = self;
			}			
		}
		else
		{
			// End:0xD4
			if(__NFUN_154__(int(InventoryGroup), int(CurrentChoice.InventoryGroup)))
			{
				// End:0xAE
				if(__NFUN_154__(int(InventoryGroup), int(CurrentWeapon.InventoryGroup)))
				{
					// End:0xAB
					if(__NFUN_130__(__NFUN_151__(int(GroupOffset), int(CurrentWeapon.GroupOffset)), __NFUN_150__(int(GroupOffset), int(CurrentChoice.GroupOffset))))
					{
						CurrentChoice = self;
					}					
				}
				else
				{
					// End:0xD1
					if(__NFUN_150__(int(GroupOffset), int(CurrentChoice.GroupOffset)))
					{
						CurrentChoice = self;
					}
				}				
			}
			else
			{
				// End:0x13D
				if(__NFUN_150__(int(InventoryGroup), int(CurrentChoice.InventoryGroup)))
				{
					// End:0x13A
					if(__NFUN_132__(__NFUN_151__(int(InventoryGroup), int(CurrentWeapon.InventoryGroup)), __NFUN_150__(int(CurrentChoice.InventoryGroup), int(CurrentWeapon.InventoryGroup))))
					{
						CurrentChoice = self;
					}					
				}
				else
				{
					// End:0x187
					if(__NFUN_130__(__NFUN_150__(int(CurrentChoice.InventoryGroup), int(CurrentWeapon.InventoryGroup)), __NFUN_151__(int(InventoryGroup), int(CurrentWeapon.InventoryGroup))))
					{
						CurrentChoice = self;
					}
				}
			}
		}
	}
	// End:0x19B
	if(__NFUN_114__(Inventory, none))
	{
		return CurrentChoice;		
	}
	else
	{
		return Inventory.NextWeapon(CurrentChoice, CurrentWeapon);
	}
	return;
}
