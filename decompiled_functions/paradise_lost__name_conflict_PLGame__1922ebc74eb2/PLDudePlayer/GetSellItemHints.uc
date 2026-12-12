Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLDudePlayer.GetSellItemHints'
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
