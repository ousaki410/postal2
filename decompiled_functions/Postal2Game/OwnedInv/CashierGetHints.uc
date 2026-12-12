Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.OwnedInv.CashierGetHints'
function CashierGetHints()
{
	local @NULL PawnOwner;

	// End:0xD8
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
			// End:0xD8
			if(__NFUN_130__(bUsePaidHints, __NFUN_119__(LegalOwner, none)))
			{
				str1 = PaidHint1;
				str2 = __NFUN_112__(PaidHint2, string(Price));
			}
		}
	}
	return;
}
