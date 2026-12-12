Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.ACTION_CoreyDudeLine.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	dp = PLDudePlayer(GetPlayer(C));
	// End:0x35
	if(__NFUN_119__(dp, none))
	{
		dp.SaidCoreyLine(Duration);
	}
	dp2 = TWPDudePlayer(GetPlayer(C));
	// End:0x6A
	if(__NFUN_119__(dp2, none))
	{
		dp2.SaidCoreyLine(Duration);
	}
	return false;
	return;
}
