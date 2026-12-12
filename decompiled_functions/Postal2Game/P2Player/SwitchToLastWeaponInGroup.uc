Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SwitchToLastWeaponInGroup'
exec function SwitchToLastWeaponInGroup()
{
	local int GroupNum;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0x39
	if(__NFUN_132__(__NFUN_114__(Pawn, none), __NFUN_114__(Pawn.Inventory, none)))
	{
		return;
	}
	StopFiring();
	Inv = Pawn.Inventory;
	lastoffset = -1;
	J0x5E:

	// End:0x139 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0xF0
		if(__NFUN_119__(Weapon(Inv), none))
		{
			// End:0xF0
			if(Weapon(Inv).AmmoType.HasAmmo())
			{
				// End:0xF0
				if(__NFUN_130__(__NFUN_154__(int(Inv.InventoryGroup), GroupNum), __NFUN_151__(int(Inv.GroupOffset), lastoffset)))
				{
					Last = Inv;
					lastoffset = int(Inv.GroupOffset);
				}
			}
		}
		// End:0x122
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0x122
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0x139;
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x5E;
	}
	J0x139:

	// End:0x160
	if(__NFUN_119__(Last, none))
	{
		Pawn.PendingWeapon = Weapon(Last);		
	}
	else
	{
		return;
	}
	// End:0x193
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0x1A9
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return;
	}
	// End:0x1E9
	if(__NFUN_132__(__NFUN_114__(Pawn.Weapon, none), Pawn.Weapon.bDeleteMe))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x238
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon), __NFUN_119__(Pawn.PendingWeapon, none)))
	{
		Pawn.Weapon.PutDown();
	}
	return;
}
