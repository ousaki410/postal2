// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.WipeHouseCashierController.ExchangeGoodsAndServices.PickDealNumber

function PickDealNumber()
{
	local int ReturnValue;

	return MyPawn.myDialog.GetValidNumber(, MyCashReg.DealNumberMax);
	return;
}

// obj decompile PLPawns.WipeHouseCashierController.GetPriceHikeCount

function GetPriceHikeCount()
{
	local int ReturnValue;

	// End:0x3B
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		usegs = P2GameInfoSingle(Level.Game).TheGameState;
	}
	// End:0xAF
	if(__NFUN_119__(usegs, none))
	{
		i = 0;
		J0x4D:

		// End:0xAF [Loop If]
		if(__NFUN_150__(i, usegs.GameStateVariables.Length))
		{
			// End:0xA5
			if(__NFUN_254__(usegs.GameStateVariables[i].VarName, 'WipeHouse_Pricehikes'))
			{
				return int(usegs.GameStateVariables[i].Value);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4D;
		}
	}
	return -1;
	return;
}

// obj decompile PLPawns.WipeHouseCashierController.WaitOnDudeToPay.DudeHasNoMoney

function DudeHasNoMoney()
{
	local @NULL CheckP;

	Inv = CheckP.Inventory;
	J0x14:

	// End:0x69 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x52
		if(__NFUN_130__(__NFUN_119__(MoneyInv(Inv), none), __NFUN_179__(P2PowerupInv(Inv).Amount, float(CheckMoney))))
		{
			return false;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	return true;
	return;
}
