Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.DialogWipeHouseCashier.FillInLines'
function FillInLines()
{
	super.FillInLines();
	Clear(lGreeting);
	AddTo(lGreeting, "PL-Dialog.TuesdayA.Cashier-WelcomeToTheWipeHouse", 1);
	Clear(lNumbers_Thatllbe);
	AddTo(lNumbers_Thatllbe, "PL-Dialog.TuesdayA.Cashier-ThatllBe", 1);
	Clear(lNumbers_Dollars);
	AddTo(lNumbers_Dollars, "PL-Dialog.TuesdayA.Cashier-Dollars", 1);
	AddTo(lNumbers_Dollars, "PL-Dialog.TuesdayA.Cashier-Bucks", 1);
	Clear(lWipeHouse_PriceHike1);
	AddTo(lWipeHouse_PriceHike1, "PL-Dialog.TuesdayA.Cashier-ShameAboutPriceHike", 1);
	Clear(lWipeHouse_PriceHike2);
	AddTo(lWipeHouse_PriceHike2, "PL-Dialog.TuesdayA.Cashier-AnotherPriceHike", 1);
	return;
}
