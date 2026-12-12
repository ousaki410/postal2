Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.ClientSetWeapon'
function ClientSetWeapon()
{
	local Class WeaponClass;

	Inv = Pawn.Inventory;
	J0x14:

	// End:0xFB [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		__NFUN_165__(Count);
		// End:0x37
		if(__NFUN_151__(Count, 5000))
		{
			return;
		}
		// End:0x55
		if(__NFUN_129__(__NFUN_258__(Inv.Class, WeaponClass)))
		{			
		}
		else
		{
			// End:0x94
			if(__NFUN_114__(Pawn.Weapon, none))
			{
				Pawn.PendingWeapon = Weapon(Inv);
				Pawn.ChangedWeapon();				
			}
			else
			{
				// End:0xE2
				if(__NFUN_119__(Pawn.Weapon, Weapon(Inv)))
				{
					Pawn.PendingWeapon = Weapon(Inv);
					Pawn.Weapon.PutDown();
				}
			}
			return;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
