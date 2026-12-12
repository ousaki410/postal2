Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.DialogCash4Cats.FillInLines'
function FillInLines()
{
	super.FillInLines();
	Clear(lGreeting);
	AddTo(lGreeting, "PL-Dialog.TuesdayA.Cash4Cats-PussyForSale", 1);
	AddTo(lGreeting, "PL-Dialog.TuesdayA.Cash4Cats-SparePussyCats", 1);
	Clear(lCashier_ForThatIllGive);
	AddTo(lCashier_ForThatIllGive, "PL-Dialog.TuesdayA.Cash4CatsCashier-2ForThatLot", 1);
	AddTo(lCashier_ForThatIllGive, "PL-Dialog.TuesdayA.Cash4Cats-IllBuyThoseFor", 1);
	return;
}
