Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignWeapon.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	// End:0x42
	if(__NFUN_130__(__NFUN_132__(Instigator.__NFUN_303__('Dude'), Instigator.__NFUN_303__('AWDude')), __NFUN_152__(Instigator.Health, 0)))
	{
		return;
	}
	P = __NFUN_278__(PickupClass, Instigator,, StartLocation);
	// End:0x278
	if(__NFUN_119__(P, none))
	{
		// End:0x85
		if(__NFUN_119__(P, none))
		{
			P.Instigator = Instigator;
		}
		// End:0x9B
		if(__NFUN_119__(Instigator, none))
		{
			DetachFromPawn(Instigator);
		}
		bAmmoInUse = false;
		// End:0x14A
		if(__NFUN_119__(Instigator, none))
		{
			Inv = Instigator.Inventory;
			J0xC2:

			// End:0x12B [Loop If]
			if(__NFUN_119__(Inv, none))
			{
				// End:0x114
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inv, self), __NFUN_119__(Weapon(Inv), none)), __NFUN_114__(Weapon(Inv).AmmoType, AmmoType)))
				{
					bAmmoInUse = true;
					// [Explicit Break]
					goto J0x12B;
				}
				Inv = Inv.Inventory;
				// [Loop Continue]
				goto J0xC2;
			}
			J0x12B:

			// End:0x14A
			if(__NFUN_129__(bAmmoInUse))
			{
				AmmoType.DetachFromPawn(Instigator);
			}
		}
		ClientWeaponThrown();
		// End:0x1D1
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
		{
			Instigator.DeleteInventory(self);
			// End:0x1D1
			if(__NFUN_151__(Instigator.Health, 0))
			{
				// End:0x1D1
				if(__NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_129__(bAmmoInUse)))
				{
					Instigator.DeleteInventory(AmmoType);
				}
			}
		}
		SetDefaultDisplayProperties();
		Inventory = none;
		StopAnimating();
		bTossedOut = true;
		// End:0x25B
		if(__NFUN_119__(P, none))
		{
			P.Skins[0] = ProtestSkin;
			P2WeaponPickup(P).bTossedOut = true;
			P.InitDroppedPickupFor(self);
			// End:0x25B
			if(__NFUN_129__(P.bDeleteMe))
			{
				P.Velocity = Velocity;
			}
		}
		Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		Instigator = none;
		__NFUN_279__();
	}
	// End:0x2A1
	if(__NFUN_119__(A, none))
	{
		DetachFromBone(A);
		A.__NFUN_279__();
		A = none;
	}
	return;
}
