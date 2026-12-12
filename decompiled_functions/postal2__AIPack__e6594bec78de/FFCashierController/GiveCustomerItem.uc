Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.FFCashierController.GiveCustomerItem'
function GiveCustomerItem()
{
	local @NULL ReturnValue;

	thisinv = InterestPawn.CreateInventoryByClass(MyCashReg.ItemGiven, CreatedNow);
	// End:0x2AB
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x5A
		if(__NFUN_154__(int(CreatedNow), 1))
		{
			GiveAmount = __NFUN_147__(MyCashReg.MaxNumberOfItemsGiven, 1);			
		}
		else
		{
			GiveAmount = MyCashReg.MaxNumberOfItemsGiven;
		}
		// End:0x267
		if(__NFUN_151__(GiveAmount, 0))
		{
			pinv = P2PowerupInv(thisinv);
			weapinv = P2Weapon(thisinv);
			ainv = P2AmmoInv(thisinv);
			// End:0x122
			if(__NFUN_130__(__NFUN_119__(pinv, none), __NFUN_151__(MyCashReg.MaxNumberOfItemsGiven, 0)))
			{
				pinv.AddAmount(int(__NFUN_171__(Class<P2PowerupPickup>(pinv.PickupClass).default.AmountToAdd, float(GiveAmount))));
				// End:0x11F
				if(__NFUN_119__(InterestPawn, none))
				{
					InterestPawn.SelectedItem = pinv;
				}				
			}
			else
			{
				// End:0x22A
				if(__NFUN_119__(weapinv, none))
				{
					// End:0x149
					if(__NFUN_119__(weapinv, none))
					{
						weapinv.bJustMade = true;
					}
					thisinv.GiveTo(InterestPawn);
					// End:0x1BE
					if(__NFUN_119__(weapinv, none))
					{
						// End:0x19E
						if(__NFUN_119__(thisinv.PickupClass, none))
						{
							AmmoGive = Class<P2WeaponPickup>(thisinv.PickupClass).default.AmmoGiveCount;
						}
						weapinv.GiveAmmoFromPickup(InterestPawn, __NFUN_144__(GiveAmount, AmmoGive));
					}
					thisinv.PickupFunction(InterestPawn);
					// End:0x20B
					if(__NFUN_130__(__NFUN_119__(weapinv, none), __NFUN_151__(int(weapinv.ViolenceRank), 0)))
					{
						P2Pawn(InterestPawn).bHasViolentWeapon = true;
					}
					// End:0x227
					if(__NFUN_119__(weapinv, none))
					{
						weapinv.bJustMade = false;
					}					
				}
				else
				{
					// End:0x267
					if(__NFUN_119__(ainv, none))
					{
						ainv.AddAmmo(__NFUN_144__(Class<P2AmmoPickup>(ainv.PickupClass).default.AmmoAmount, GiveAmount));
					}
				}
			}
		}
		// End:0x2AB
		if(__NFUN_119__(P2Player(InterestPawn.Controller), none))
		{
			P2Player(InterestPawn.Controller).HandlePickupClass(thisinv.PickupClass);
		}
	}
	return thisinv;
	return;
}
