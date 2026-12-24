// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.VariablePriceCashierController.ExchangeGoodsAndServices.DecideCustomerMoney

function DecideCustomerMoney()
{
	local int ReturnValue;

	// End:0x1E
	if(__NFUN_119__(MyPriceBoard, none))
	{
		return MyPriceBoard.GetPrice();		
	}
	else
	{
		__NFUN_232__(__NFUN_168__(string(self), "HAS NO PRICE BOARD ========================================="));
	}
	return;
}

// obj decompile PLPawns.VariablePriceCashierController.GetTotalCostOfYourProducts

function GetTotalCostOfYourProducts()
{
	local @NULL CheckP;

	// End:0x20
	if(__NFUN_119__(MyPriceBoard, none))
	{
		return float(MyPriceBoard.GetPrice());		
	}
	else
	{
		__NFUN_232__(__NFUN_168__(string(self), "HAS NO PRICE BOARD ========================================="));
	}
	return;
}

// obj decompile PLPawns.VariablePriceCashierController.PostBeginPlay

event PostBeginPlay()
{
	local @NULL UseBoard;

	usedist = 1000000.0000000;
	// End:0x77
	foreach __NFUN_313__(Class'PLBase.PriceBoard', UseBoard)
	{
		// End:0x76
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Pawn.Location, UseBoard.Location)), usedist))
		{
			usedist = __NFUN_225__(__NFUN_216__(Pawn.Location, UseBoard.Location));
			MyPriceBoard = UseBoard;
		}		
	}	
	__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "initialized using price board"), string(MyPriceBoard)));
	return;
}
