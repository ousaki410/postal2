// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ReverseCashierController.AcceptItem

function AcceptItem()
{
	local @NULL Payer;

	TotalCost = FullAmount;
	// End:0x32
	if(__NFUN_132__(__NFUN_114__(thisitem, none), __NFUN_119__(thisitem.Class, InterestInventoryClass)))
	{
		return false;
	}
	// End:0x41
	if(__NFUN_178__(TotalCost, float(0)))
	{
		return false;
	}
	// End:0x67
	if(__NFUN_176__(FullAmount, TotalCost))
	{
		AmountTaken = 0.0000000;
		__NFUN_113__('DudeHasInsufficientFunds');
		return false;		
	}
	else
	{
		AmountTaken = TotalCost;
		AmountTakenFromDude = AmountTaken;
		// End:0x9F
		if(__NFUN_119__(MoneyInv(thisitem), none))
		{
			RecordMoneySpent(Payer, int(TotalCost));
		}
		// End:0x134
		if(__NFUN_130__(__NFUN_119__(catinv(thisitem), none), __NFUN_119__(PlayerController(Payer.Controller), none)))
		{
			// End:0x134
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Payer.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Payer.Controller), 'PLCatsSold', int(FullAmount), true);
			}
		}
		__NFUN_113__('TakePaymentFromDude');
		return true;
	}
	return;
}

// obj decompile PLPawns.ReverseCashierController.ExchangeWithDude.SetupCustomer

function SetupCustomer()
{
	InterestInventoryClass = MyCashReg.ItemGiven;
	SetupDudeCustomer();
	return;
}

// obj decompile PLPawns.ReverseCashierController.GetTotalCostOfYourProducts

function GetTotalCostOfYourProducts()
{
	local @NULL CheckP;

	UseInv = P2PowerupInv(CheckP.FindInventoryType(MyCashReg.ItemGiven));
	return __NFUN_171__(float(MyCashReg.ItemCostMax), UseInv.Amount);
	return;
}

// obj decompile PLPawns.ReverseCashierController.GiveCustomerItem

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

// obj decompile PLPawns.ReverseCashierController.TakePaymentFromDude.FinishTransaction

function FinishTransaction()
{
	// End:0x17
	if(__NFUN_114__(LastSoldItem, none))
	{
		LastSoldItem = GiveCustomerItem();
	}
	return;
}
