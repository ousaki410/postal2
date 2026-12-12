Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ArcadeMoneyInv.Activated.CheckToPayInterest'
function CheckToPayInterest()
{
	local @NULL P;

	PC = PlayerController(Pawn(Owner).Controller);
	// End:0x2B
	if(__NFUN_114__(PC, none))
	{
		return;
	}
	super.CheckToPayInterest();
	// End:0x7A
	foreach Owner.__NFUN_307__(Class'PostalArcade.ArcadePointPlus', P)
	{
		// End:0x79
		if(P.AcceptToken(PC, self))
		{
			ReduceAmount(P.TokensRequired);			
			return;
		}		
	}	
	return;
}
