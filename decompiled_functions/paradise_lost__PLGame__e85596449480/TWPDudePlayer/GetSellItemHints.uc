Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPDudePlayer.GetSellItemHints'
function GetSellItemHints()
{
	local string str1;

	// End:0x72
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_119__(InterestPawn.Controller, none)), __NFUN_119__(ReverseCashierController(InterestPawn.Controller), none)), __NFUN_114__(MoneyInv(MyPawn.SelectedItem), none)))
	{
		str1 = SellHint1;
		str2 = SellHint2;
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
