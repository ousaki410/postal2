Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.ClearCutter'
function ClearCutter()
{
	local @NULL Cutter;

	// End:0x78
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Cutter, none), __NFUN_151__(Cutter.Health, 0)), Cutter.bPlayer), bNoOneInLine))
	{
		i = 0;
		J0x47:

		// End:0x78 [Loop If]
		if(__NFUN_150__(i, MyOperators.Length))
		{
			MyOperators[i].bPlayerCutInLine = false;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x47;
		}
	}
	return;
}
