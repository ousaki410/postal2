Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ReverseCashierController.GiveCustomerItem'
function GiveCustomerItem()
{
	local @NULL ReturnValue;

	thisinv = InterestPawn.CreateInventoryByClass(Class'Inventory.MoneyInv', CreatedNow);
	// End:0x348
	if(__NFUN_119__(thisinv, none))
	{
		// End:0xF2
		if(InterestPawn.Controller.bIsPlayer)
		{
			// End:0x79
			if(__NFUN_154__(int(CreatedNow), 1))
			{
				GiveAmount = int(__NFUN_175__(__NFUN_171__(AmountTakenFromDude, float(MyCashReg.ItemCostMax)), float(1)));				
			}
			else
			{
				GiveAmount = int(__NFUN_171__(AmountTakenFromDude, float(MyCashReg.ItemCostMax)));
			}
			__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("We took", string(AmountTakenFromDude)), "and the cost is"), string(MyCashReg.ItemCostMax)), "final give amount"), string(GiveAmount)));			
		}
		else
		{
			// End:0x119
			if(__NFUN_154__(int(CreatedNow), 1))
			{
				GiveAmount = __NFUN_147__(MyCashReg.ItemCostMax, 1);				
			}
			else
			{
				GiveAmount = MyCashReg.ItemCostMax;
			}
		}
		// End:0x304
		if(__NFUN_151__(GiveAmount, 0))
		{
			pinv = P2PowerupInv(thisinv);
			weapinv = P2Weapon(thisinv);
			ainv = P2AmmoInv(thisinv);
			// End:0x1BF
			if(__NFUN_130__(__NFUN_119__(pinv, none), __NFUN_151__(MyCashReg.MaxNumberOfItemsGiven, 0)))
			{
				pinv.AddAmount(GiveAmount);
				// End:0x1BC
				if(__NFUN_119__(InterestPawn, none))
				{
					InterestPawn.SelectedItem = pinv;
				}				
			}
			else
			{
				// End:0x2C7
				if(__NFUN_119__(weapinv, none))
				{
					// End:0x1E6
					if(__NFUN_119__(weapinv, none))
					{
						weapinv.bJustMade = true;
					}
					thisinv.GiveTo(InterestPawn);
					// End:0x25B
					if(__NFUN_119__(weapinv, none))
					{
						// End:0x23B
						if(__NFUN_119__(thisinv.PickupClass, none))
						{
							AmmoGive = Class<P2WeaponPickup>(thisinv.PickupClass).default.AmmoGiveCount;
						}
						weapinv.GiveAmmoFromPickup(InterestPawn, __NFUN_144__(GiveAmount, AmmoGive));
					}
					thisinv.PickupFunction(InterestPawn);
					// End:0x2A8
					if(__NFUN_130__(__NFUN_119__(weapinv, none), __NFUN_151__(int(weapinv.ViolenceRank), 0)))
					{
						P2Pawn(InterestPawn).bHasViolentWeapon = true;
					}
					// End:0x2C4
					if(__NFUN_119__(weapinv, none))
					{
						weapinv.bJustMade = false;
					}					
				}
				else
				{
					// End:0x304
					if(__NFUN_119__(ainv, none))
					{
						ainv.AddAmmo(__NFUN_144__(Class<P2AmmoPickup>(ainv.PickupClass).default.AmmoAmount, GiveAmount));
					}
				}
			}
		}
		// End:0x348
		if(__NFUN_119__(P2Player(InterestPawn.Controller), none))
		{
			P2Player(InterestPawn.Controller).HandlePickupClass(thisinv.PickupClass);
		}
	}
	return thisinv;
	return;
}
