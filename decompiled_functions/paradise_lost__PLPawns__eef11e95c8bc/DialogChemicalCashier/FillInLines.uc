Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.DialogChemicalCashier.FillInLines'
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
