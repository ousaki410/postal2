Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SwitchToThisWeapon'
function SwitchToThisWeapon()
{
	local int GroupNum;

	// End:0x16
	if(__NFUN_114__(Pawn.Inventory, none))
	{
		return false;
	}
	StopFiring();
	Inv = Pawn.Inventory;
	J0x30:

	// End:0xE4 [Loop If]
	if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(bFoundIt)))
	{
		// End:0x9B
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Weapon(Inv), none), __NFUN_154__(int(Inv.InventoryGroup), GroupNum)), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))
		{
			bFoundIt = true;			
		}
		else
		{
			Inv = Inv.Inventory;
		}
		// End:0xE1
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0xE1
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0xE4;
			}
		}
		// [Loop Continue]
		goto J0x30;
	}
	J0xE4:

	// End:0x184
	if(bFoundIt)
	{
		// End:0x168
		if(__NFUN_132__(__NFUN_130__(__NFUN_129__(P2AmmoInv(Weapon(Inv).AmmoType).HasAmmoStrict()), __NFUN_129__(P2Weapon(Inv).bReloadableWeapon)), __NFUN_130__(__NFUN_129__(P2Weapon(Inv).HasAmmo()), P2Weapon(Inv).bReloadableWeapon)))
		{
			return false;			
		}
		else
		{
			Pawn.PendingWeapon = Weapon(Inv);
		}		
	}
	else
	{
		return bFoundIt;
	}
	// End:0x1CD
	if(__NFUN_130__(bForceReady, __NFUN_119__(P2Weapon(Pawn.PendingWeapon), none)))
	{
		P2Weapon(Pawn.PendingWeapon).SetReadyForUse(true);
	}
	// End:0x1FE
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0x219
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return bFoundIt;
	}
	// End:0x259
	if(__NFUN_132__(__NFUN_114__(Pawn.Weapon, none), Pawn.Weapon.bDeleteMe))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x2A8
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon), __NFUN_119__(Pawn.PendingWeapon, none)))
	{
		Pawn.Weapon.PutDown();
	}
	return bFoundIt;
	return;
}
