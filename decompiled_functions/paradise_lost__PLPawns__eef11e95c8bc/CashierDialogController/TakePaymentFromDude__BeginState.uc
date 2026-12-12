Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.CashierDialogController.TakePaymentFromDude.BeginState'
function BeginState()
{
	super(TalkingWithSomeoneMaster).BeginState();
	SetCoreyEffect(false);
	SetHeadTalking(false);
	UpdateResponseAfterBuy(DialogPawn.DudeHasNoItemsResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeOrdersResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeHasInsufficientFundsResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeHasNoMoneyPreCostResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeHasNoMoneyPostCostResponses);
	UpdateResponseAfterBuy(DialogPawn.DudeBuysResponses);
	return;
}
