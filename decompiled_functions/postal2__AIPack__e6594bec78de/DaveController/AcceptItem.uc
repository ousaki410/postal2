Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DaveController.AcceptItem'
function AcceptItem()
{
	local @NULL Payer;

	// End:0x26
	if(__NFUN_281__('TalkingWithSomeoneMaster'))
	{
		return super.AcceptItem(Payer, thisitem, AmountTaken, FullAmount);
	}
	// End:0x6A
	if(__NFUN_114__(P2Player(Payer.Controller).InterestPawn, MyPawn))
	{
		P2Player(Payer.Controller).InterestPawn = none;
	}
	// End:0xF6
	if(__NFUN_114__(thisitem.Class, InterestInventoryClass))
	{
		AmountTaken = FullAmount;
		CustomerPawn = P2MoCapPawn(Payer);
		checkg = P2GameInfoSingle(Level.Game);
		// End:0xF4
		if(__NFUN_119__(checkg, none))
		{
			checkg.CheckForErrandCompletion(OwnedInv(thisitem), none, MyPawn, P2Player(InterestPawn.Controller), false);
		}
		return true;
	}
	return;
}
