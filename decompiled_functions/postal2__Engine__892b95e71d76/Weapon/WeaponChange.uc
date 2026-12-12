Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.WeaponChange'
simulated function WeaponChange()
{
	local byte f;

	// End:0x9E
	if(__NFUN_154__(int(InventoryGroup), int(f)))
	{
		// End:0x99
		if(__NFUN_129__(AmmoType.HasAmmo()))
		{
			// End:0x3C
			if(__NFUN_114__(Inventory, none))
			{
				newWeapon = none;				
			}
			else
			{
				newWeapon = Inventory.WeaponChange(f);
			}
			// End:0x90
			if(__NFUN_130__(__NFUN_114__(newWeapon, none), Instigator.IsHumanControlled()))
			{
				Instigator.ClientMessage(__NFUN_112__(ItemName, MessageNoAmmo));
			}
			return newWeapon;			
		}
		else
		{
			return self;
		}		
	}
	else
	{
		// End:0xAE
		if(__NFUN_114__(Inventory, none))
		{
			return none;			
		}
		else
		{
			return Inventory.WeaponChange(f);
		}
	}
	return;
}
