Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.ReportCutter'
function ReportCutter()
{
	local @NULL Cutter;

	// End:0x6D
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Cutter, none), __NFUN_151__(Cutter.Health, 0)), Cutter.bPlayer))
	{
		i = 0;
		J0x3C:

		// End:0x6D [Loop If]
		if(__NFUN_150__(i, MyOperators.Length))
		{
			MyOperators[i].bPlayerCutInLine = true;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3C;
		}
	}
	return;
}
