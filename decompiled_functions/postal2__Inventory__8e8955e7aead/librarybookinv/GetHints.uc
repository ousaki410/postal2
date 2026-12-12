Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.librarybookinv.GetHints'
function GetHints()
{
	local @NULL PawnOwner;

	// End:0xAE
	if(__NFUN_129__(bPaidFor))
	{
		CheckP = P2Player(PawnOwner.Controller);
		// End:0xA3
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP.InterestPawn, none), __NFUN_119__(PersonController(CheckP.InterestPawn.Controller), none)), __NFUN_114__(PersonController(CheckP.InterestPawn.Controller).InterestInventoryClass, Class)))
		{
			str1 = Hint1;
			InfiniteHintTime = 1;			
		}
		else
		{
			str1 = Hint2;
		}
	}
	return;
}
