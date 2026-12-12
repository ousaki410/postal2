Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ChameleonPlus.SetupBalance'
function SetupBalance()
{
	super.SetupBalance();
	// End:0x56
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(Level.Month, 12), __NFUN_153__(Level.Day, 15)), __NFUN_152__(Level.Day, 25)))
	{
		DesiredBalance.OverallFat = 50;
	}
	return;
}
