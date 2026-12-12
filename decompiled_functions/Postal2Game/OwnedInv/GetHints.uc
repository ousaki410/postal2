Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.OwnedInv.GetHints'
function GetHints()
{
	local @NULL PawnOwner;

	// End:0x9A
	if(bAllowHints)
	{
		// End:0x34
		if(bUseCashierHints)
		{
			CashierGetHints(PawnOwner, str1, str2, str3, InfiniteHintTime);			
		}
		else
		{
			// End:0x79
			if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bPaidFor), __NFUN_119__(LegalOwner, none)), bUsePaidHints))
			{
				str1 = PaidHint1;
				str2 = __NFUN_112__(PaidHint2, string(Price));				
			}
			else
			{
				str1 = Hint1;
				str2 = Hint2;
				str3 = Hint3;
			}
		}
	}
	return;
}
