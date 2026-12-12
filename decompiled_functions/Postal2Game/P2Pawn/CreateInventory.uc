Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.CreateInventory'
function CreateInventory()
{
	local string InventoryClassName;

	InventoryClass = Level.Game.BaseMutator.GetInventoryClass(InventoryClassName);
	Inv = FindInventoryType(InventoryClass);
	// End:0x2C3
	if(__NFUN_130__(__NFUN_119__(InventoryClass, none), __NFUN_114__(Inv, none)))
	{
		Inv = __NFUN_278__(InventoryClass, self);
		CreatedNow = 1;
		// End:0x2C3
		if(__NFUN_119__(Inv, none))
		{
			weapinv = P2Weapon(Inv);
			p2inv = P2PowerupInv(Inv);
			ainv = P2AmmoInv(Inv);
			// End:0xC3
			if(__NFUN_119__(weapinv, none))
			{
				weapinv.bJustMade = true;
			}
			Inv.GiveTo(self);
			// End:0x187
			if(__NFUN_119__(weapinv, none))
			{
				// End:0x16F
				if(__NFUN_119__(Inv.PickupClass, none))
				{
					// End:0x14D
					if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
					{
						AmmoGive = Class<P2WeaponPickup>(Inv.PickupClass).default.AmmoGiveCount;						
					}
					else
					{
						AmmoGive = Class<P2WeaponPickup>(Inv.PickupClass).default.MPAmmoGiveCount;
					}
				}
				weapinv.GiveAmmoFromPickup(self, AmmoGive);				
			}
			else
			{
				// End:0x270
				if(__NFUN_119__(Inv.PickupClass, none))
				{
					// End:0x1D6
					if(__NFUN_119__(p2inv, none))
					{
						p2inv.AddAmount(int(Class<P2PowerupPickup>(Inv.PickupClass).default.AmountToAdd));						
					}
					else
					{
						// End:0x270
						if(__NFUN_119__(ainv, none))
						{
							// End:0x245
							if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
							{
								ainv.AddAmmo(Class<P2AmmoPickup>(Inv.PickupClass).default.AmmoAmount);								
							}
							else
							{
								ainv.AddAmmo(Class<P2AmmoPickup>(Inv.PickupClass).default.MPAmmoAmount);
							}
						}
					}
				}
			}
			Inv.PickupFunction(self);
			// End:0x2C3
			if(__NFUN_119__(weapinv, none))
			{
				// End:0x2A9
				if(__NFUN_151__(int(weapinv.ViolenceRank), 0))
				{
					bHasViolentWeapon = true;
				}
				// End:0x2C3
				if(weapinv.bMeleeWeapon)
				{
					bHasDistanceWeapon = true;
				}
			}
		}
	}
	return Inv;
	return;
}
