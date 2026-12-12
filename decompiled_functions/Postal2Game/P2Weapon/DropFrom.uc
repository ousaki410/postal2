Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	// End:0x42
	if(__NFUN_130__(__NFUN_132__(Instigator.__NFUN_303__('Dude'), Instigator.__NFUN_303__('AWDude')), __NFUN_152__(Instigator.Health, 0)))
	{
		return;
	}
	// End:0x1B9
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).InVeteranMode()), __NFUN_129__(Instigator.__NFUN_303__('AWDude'))), __NFUN_129__(Instigator.__NFUN_303__('Dude'))), __NFUN_129__(Instigator.__NFUN_303__('AWZombie'))))
	{
		// End:0x1B6
		if(__NFUN_178__(__NFUN_195__(), VeteranModeDropChance))
		{
			// End:0x156
			if(__NFUN_132__(__NFUN_154__(int(bDropInVeteranMode), 1), __NFUN_130__(__NFUN_154__(int(bDropInVeteranMode), 2), __NFUN_178__(__NFUN_195__(), 0.5000000))))
			{
				P = __NFUN_278__(PickupClass, Instigator,, StartLocation);
				// End:0x153
				if(__NFUN_119__(P2WeaponPickup(P), none))
				{
					P2WeaponPickup(P).AmmoGiveCount = int(Class<P2WeaponPickup>(PickupClass).default.DeadNPCAmmoGiveRange.Min);
				}				
			}
			else
			{
				P = __NFUN_278__(AmmoType.PickupClass, Instigator,, StartLocation);
				// End:0x1B6
				if(__NFUN_119__(P2AmmoPickup(P), none))
				{
					P2AmmoPickup(P).AmmoAmount = int(Class<P2WeaponPickup>(PickupClass).default.DeadNPCAmmoGiveRange.Min);
				}
			}
		}		
	}
	else
	{
		P = __NFUN_278__(PickupClass, Instigator,, StartLocation);
	}
	// End:0x451
	if(__NFUN_119__(P, none))
	{
		// End:0x1FC
		if(__NFUN_119__(P, none))
		{
			P.Instigator = Instigator;
		}
		// End:0x212
		if(__NFUN_119__(Instigator, none))
		{
			DetachFromPawn(Instigator);
		}
		// End:0x27D
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2Player(Instigator.Controller), none)), P2GameInfoSingle(Level.Game).GetPlayer().UseGroupLimit()))
		{
			bAmmoInUse = true;			
		}
		else
		{
			bAmmoInUse = false;
		}
		// End:0x339
		if(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_129__(bAmmoInUse)))
		{
			Inv = Instigator.Inventory;
			J0x2B1:

			// End:0x31A [Loop If]
			if(__NFUN_119__(Inv, none))
			{
				// End:0x303
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inv, self), __NFUN_119__(Weapon(Inv), none)), __NFUN_114__(Weapon(Inv).AmmoType, AmmoType)))
				{
					bAmmoInUse = true;
					// [Explicit Break]
					goto J0x31A;
				}
				Inv = Inv.Inventory;
				// [Loop Continue]
				goto J0x2B1;
			}
			J0x31A:

			// End:0x339
			if(__NFUN_129__(bAmmoInUse))
			{
				AmmoType.DetachFromPawn(Instigator);
			}
		}
		ClientWeaponThrown();
		// End:0x3C0
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
		{
			Instigator.DeleteInventory(self);
			// End:0x3C0
			if(__NFUN_151__(Instigator.Health, 0))
			{
				// End:0x3C0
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
		// End:0x434
		if(__NFUN_119__(P, none))
		{
			P2WeaponPickup(P).bTossedOut = true;
			P.InitDroppedPickupFor(self);
			// End:0x434
			if(__NFUN_129__(P.bDeleteMe))
			{
				P.Velocity = Velocity;
			}
		}
		Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		Instigator = none;
		__NFUN_279__();
	}
	return;
}
