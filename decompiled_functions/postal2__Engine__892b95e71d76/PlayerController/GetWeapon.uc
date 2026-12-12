Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.GetWeapon'
exec function GetWeapon()
{
	local Class NewWeaponClass;

	// End:0x5C
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Pawn.Inventory, none), __NFUN_114__(NewWeaponClass, none)), __NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_114__(Pawn.Weapon.Class, NewWeaponClass))))
	{
		return;
	}
	Inv = Pawn.Inventory;
	J0x70:

	// End:0x15A [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x12B
		if(__NFUN_114__(Inv.Class, NewWeaponClass))
		{
			Pawn.PendingWeapon = Weapon(Inv);
			// End:0x111
			if(__NFUN_129__(Pawn.PendingWeapon.HasAmmo()))
			{
				ClientMessage(__NFUN_112__(Pawn.PendingWeapon.ItemName, Pawn.PendingWeapon.MessageNoAmmo));
				Pawn.PendingWeapon = none;
				return;
			}
			Pawn.Weapon.PutDown();
			return;
		}
		__NFUN_165__(Count);
		// End:0x143
		if(__NFUN_151__(Count, 5000))
		{
			return;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x70;
	}
	return;
}
