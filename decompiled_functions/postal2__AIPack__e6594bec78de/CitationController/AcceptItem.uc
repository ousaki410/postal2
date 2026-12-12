Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CitationController.AcceptItem'
function AcceptItem()
{
	local @NULL Payer;

	// End:0x32
	if(__NFUN_114__(thisitem.Class, Class'Inventory.MoneyInv'))
	{
		OtherItem = Payer.FindInventoryType(InterestInventoryClass);
	}
	// End:0x66
	if(__NFUN_119__(OtherItem, none))
	{
		AcceptItemAndCash(Payer, OtherItem, P2PowerupInv(thisitem), AmountTaken, FullAmount);
		return false;		
	}
	else
	{
		__NFUN_113__('DudeHasNoItem');
		return false;
	}
	return;
}
