Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.AwaitLinks.CheckForSameStandPoints'
function CheckForSameStandPoints()
{
	local int i;

	// End:0x102
	if(__NFUN_151__(MyOperators.Length, 1))
	{
		i = 0;
		J0x13:

		// End:0x102 [Loop If]
		if(__NFUN_150__(i, MyOperators.Length))
		{
			j = __NFUN_146__(i, 1);
			J0x31:

			// End:0xF8 [Loop If]
			if(__NFUN_150__(j, MyOperators.Length))
			{
				// End:0xEE
				if(__NFUN_114__(MyOperators[i].CustomerStand, MyOperators[j].CustomerStand))
				{
					__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("multiple cashiers using same customer stand ", string(MyOperators[i])), " and "), string(MyOperators[j])), " are sharing "), string(MyOperators[i].CustomerStand)));
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x31;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x13;
		}
	}
	return;
}
