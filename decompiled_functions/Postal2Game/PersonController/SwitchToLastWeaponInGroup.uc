Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SwitchToLastWeaponInGroup'
function SwitchToLastWeaponInGroup()
{
	local int GroupNum;

	// End:0x16
	if(__NFUN_114__(Pawn.Inventory, none))
	{
		return;
	}
	StopFiring();
	Inv = Pawn.Inventory;
	lastoffset = -1;
	J0x3B:

	// End:0xE4 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0xCD
		if(__NFUN_119__(Weapon(Inv), none))
		{
			// End:0xCD
			if(Weapon(Inv).AmmoType.HasAmmo())
			{
				// End:0xCD
				if(__NFUN_130__(__NFUN_154__(int(Inv.InventoryGroup), GroupNum), __NFUN_151__(int(Inv.GroupOffset), lastoffset)))
				{
					Last = Inv;
					lastoffset = int(Inv.GroupOffset);
				}
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x3B;
	}
	// End:0x10B
	if(__NFUN_119__(Last, none))
	{
		Pawn.PendingWeapon = Weapon(Last);		
	}
	else
	{
		return;
	}
	// End:0x13E
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0x154
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return;
	}
	// End:0x177
	if(__NFUN_114__(Pawn.Weapon, none))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x1C6
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon), __NFUN_119__(Pawn.PendingWeapon, none)))
	{
		Pawn.Weapon.PutDown();
	}
	return;
}
