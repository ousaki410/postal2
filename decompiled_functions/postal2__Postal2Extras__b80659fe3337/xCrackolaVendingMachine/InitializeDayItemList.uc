Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.xCrackolaVendingMachine.InitializeDayItemList'
function InitializeDayItemList()
{
	local int i;

	DayIndex = GetDayIndex();
	switch(DayIndex)
	{
		// End:0x26
		case 5:
			ItemList = MondayItemList;
			// End:0x3C
			break;
		// End:0x39
		case 6:
			ItemList = TuesdayItemList;
			// End:0x3C
			break;
		// End:0xFFFF
		default:
			break;
	}
	super.InitializeDayItemList();
	return;
}
