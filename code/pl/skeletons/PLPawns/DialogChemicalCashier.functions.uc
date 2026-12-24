// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.DialogChemicalCashier.FillInLines

function FillInLines()
{
	super.FillInLines();
	Clear(lCashier_PleaseTakeATicket);
	AddTo(lCashier_PleaseTakeATicket, "PL-Dialog2.ThursdayErrandA.FemaleReceptionist-1TakeANumber", 1);
	Clear(lCashier_PleaseWaitYourTurn);
	AddTo(lCashier_PleaseWaitYourTurn, "PL-Dialog2.ThursdayErrandA.FemaleReceptionist-2ICannotServeYou", 1);
	AddTo(lCashier_PleaseWaitYourTurn, "PL-Dialog2.ThursdayErrandA.FemaleReceptionist-2PleaseWait", 1);
	Clear(lCashier_NowServing);
	AddTo(lCashier_NowServing, "PL-Dialog2.ThursdayErrandA.FemaleReceptionist-3ServingNumberThirty", 1);
	Clear(lChemCashier_ThankYou);
	AddTo(lChemCashier_ThankYou, "PL-Dialog2.ThursdayErrandA.FemaleReceptionist-4ThankYouForPatronage", 1);
	Clear(lChemCashier_ThatllBe);
	AddTo(lChemCashier_ThatllBe, "PL-Dialog2.ThursdayErrandA.FemaleReceptionist-4ThankYouForShopping", 1);
	return;
}
