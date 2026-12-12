Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.HandlePickupQuery'
function HandlePickupQuery()
{
	local @NULL item;

	// End:0x1D
	if(__NFUN_114__(item.Class, ErrandPickupClass))
	{
		return false;		
	}
	else
	{
		// End:0x312
		if(__NFUN_132__(__NFUN_114__(Class, item.InventoryType), __NFUN_130__(__NFUN_119__(P2WeaponPickup(item), none), __NFUN_114__(Class, P2WeaponPickup(item).ShortSleeveType))))
		{
			// End:0xAC
			if(__NFUN_130__(WeaponPickup(item).bWeaponStay, __NFUN_132__(__NFUN_114__(P2WeaponPickup(item), none), __NFUN_129__(P2WeaponPickup(item).bTossedOut))))
			{
				return true;
			}
			P = Pawn(Owner);
			// End:0x2F7
			if(__NFUN_119__(P2AmmoInv(AmmoType), none))
			{
				// End:0x135
				if(P2AmmoInv(AmmoType).bInfinite)
				{
					// End:0x130
					if(__NFUN_119__(P2Player(Instigator.Controller), none))
					{
						P2Player(Instigator.Controller).myHUD.LocalizedMessage(Class'FPSGame.PickupMessagePlus',,,,, TooManyOfTheseHint);
					}
					return true;					
				}
				else
				{
					// End:0x1A8
					if(__NFUN_154__(AmmoType.AmmoAmount, AmmoType.MaxAmmo))
					{
						// End:0x1A3
						if(__NFUN_119__(P2Player(Instigator.Controller), none))
						{
							P2Player(Instigator.Controller).myHUD.LocalizedMessage(Class'FPSGame.PickupMessagePlus',,,,, TooMuchAmmoHint);
						}
						return true;						
					}
					else
					{
						OldAmmo = AmmoType.AmmoAmount;
						// End:0x235
						if(__NFUN_119__(item, none))
						{
							// End:0x219
							if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
							{
								NewAmmo = P2WeaponPickup(item).AmmoGiveCount;								
							}
							else
							{
								NewAmmo = P2WeaponPickup(item).MPAmmoGiveCount;
							}							
						}
						else
						{
							// End:0x287
							if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
							{
								NewAmmo = P2WeaponPickup(item).default.AmmoGiveCount;								
							}
							else
							{
								NewAmmo = P2WeaponPickup(item).default.MPAmmoGiveCount;
							}
						}
						// End:0x2F7
						if(__NFUN_130__(__NFUN_130__(AmmoType.AddAmmo(NewAmmo), __NFUN_154__(OldAmmo, 0)), __NFUN_119__(P.Weapon.Class, item.InventoryType)))
						{
							ClientWeaponSet(true);
						}
					}
				}
			}
			item.AnnouncePickup(Pawn(Owner));
			return true;
		}
	}
	// End:0x31F
	if(__NFUN_114__(Inventory, none))
	{
		return false;
	}
	return Inventory.HandlePickupQuery(item);
	return;
}
