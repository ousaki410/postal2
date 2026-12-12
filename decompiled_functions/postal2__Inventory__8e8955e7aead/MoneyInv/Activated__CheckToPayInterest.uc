Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MoneyInv.Activated.CheckToPayInterest'
function CheckToPayInterest()
{
	local @NULL thispawn;

	thispawn = P2Pawn(Owner);
	CheckP = P2Player(thispawn.Controller);
	// End:0x99
	if(__NFUN_119__(CheckP.InterestPawn, none))
	{
		personc = PersonController(CheckP.InterestPawn.Controller);
		// End:0x99
		if(__NFUN_119__(personc, none))
		{
			// End:0x99
			if(personc.AcceptItem(thispawn, self, AmountTaken, Amount))
			{
				ReduceAmount(int(AmountTaken));
			}
		}
	}
	return;
}
