Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.GetBriberyHints'
function GetBriberyHints()
{
	local string str1;

	// End:0x72
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_119__(InterestPawn.Controller, none)), __NFUN_119__(PoliceController(InterestPawn.Controller), none)), __NFUN_119__(MoneyInv(MyPawn.SelectedItem), none)))
	{
		str1 = CopBribeHint1;
		str2 = CopBribeHint2;
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
