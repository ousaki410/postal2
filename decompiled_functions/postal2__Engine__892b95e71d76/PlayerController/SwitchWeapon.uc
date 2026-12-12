Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.SwitchWeapon'
exec function SwitchWeapon()
{
	local byte f;

	// End:0x39
	if(__NFUN_132__(__NFUN_132__(__NFUN_119__(Level.Pauser, none), __NFUN_114__(Pawn, none)), __NFUN_114__(Pawn.Inventory, none)))
	{
		return;
	}
	// End:0x9B
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_119__(Pawn.Weapon.Inventory, none)))
	{
		newWeapon = Pawn.Weapon.Inventory.WeaponChange(f);		
	}
	else
	{
		newWeapon = none;
	}
	// End:0xD0
	if(__NFUN_114__(newWeapon, none))
	{
		newWeapon = Pawn.Inventory.WeaponChange(f);
	}
	// End:0xDD
	if(__NFUN_114__(newWeapon, none))
	{
		return;
	}
	// End:0x117
	if(__NFUN_114__(Pawn.Weapon, none))
	{
		Pawn.PendingWeapon = newWeapon;
		Pawn.ChangedWeapon();		
	}
	else
	{
		// End:0x170
		if(__NFUN_119__(Pawn.Weapon, newWeapon))
		{
			Pawn.PendingWeapon = newWeapon;
			// End:0x170
			if(__NFUN_129__(Pawn.Weapon.PutDown()))
			{
				Pawn.PendingWeapon = none;
			}
		}
	}
	return;
}
