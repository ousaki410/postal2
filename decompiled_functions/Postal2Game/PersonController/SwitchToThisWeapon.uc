Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SwitchToThisWeapon'
function SwitchToThisWeapon()
{
	local int GroupNum;

	// End:0x60
	if(__NFUN_132__(__NFUN_114__(Pawn.Inventory, none), __NFUN_130__(__NFUN_154__(int(Pawn.Weapon.InventoryGroup), GroupNum), __NFUN_154__(int(Pawn.Weapon.GroupOffset), OffsetNum))))
	{
		return false;
	}
	StopFiring();
	Inv = Pawn.Inventory;
	J0x7A:

	// End:0xFC [Loop If]
	if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(bFoundIt)))
	{
		// End:0xE5
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Weapon(Inv), none), __NFUN_154__(int(Inv.InventoryGroup), GroupNum)), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))
		{
			bFoundIt = true;			
		}
		else
		{
			Inv = Inv.Inventory;
		}
		// [Loop Continue]
		goto J0x7A;
	}
	// End:0x121
	if(bFoundIt)
	{
		Pawn.PendingWeapon = Weapon(Inv);		
	}
	else
	{
		return bFoundIt;
	}
	// End:0x159
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0x174
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return bFoundIt;
	}
	// End:0x197
	if(__NFUN_114__(Pawn.Weapon, none))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x1D0
	if(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon))
	{
		Pawn.Weapon.PutDown();
	}
	return bFoundIt;
	return;
}
