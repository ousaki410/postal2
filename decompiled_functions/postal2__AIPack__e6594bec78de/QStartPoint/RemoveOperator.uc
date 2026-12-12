Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.RemoveOperator'
function RemoveOperator()
{
	local @NULL thisone;

	// End:0x1D
	if(__NFUN_151__(MyOperators.Length, 0))
	{
		currentone = MyOperators[CurrentOperatorI];
	}
	J0x1D:

	// End:0x4E [Loop If]
	if(__NFUN_130__(__NFUN_150__(i, MyOperators.Length), __NFUN_119__(thisone, MyOperators[i])))
	{
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1D;
	}
	// End:0x82
	if(__NFUN_150__(i, MyOperators.Length))
	{
		// End:0x7F
		if(__NFUN_114__(thisone, MyOperators[i]))
		{
			MyOperators.Remove(i, 1);
		}		
	}
	else
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(" couldn't find ", string(thisone)), " thought it was "), string(i)), " place, in a list "), string(MyOperators.Length)), " long"));
	}
	// End:0x133
	if(__NFUN_119__(currentone, none))
	{
		CurrentOperatorI = 0;
		// End:0x133
		if(__NFUN_151__(MyOperators.Length, 0))
		{
			J0x102:

			// End:0x133 [Loop If]
			if(__NFUN_130__(__NFUN_150__(CurrentOperatorI, MyOperators.Length), __NFUN_119__(currentone, MyOperators[CurrentOperatorI])))
			{
				__NFUN_165__(CurrentOperatorI);
				// [Loop Continue]
				goto J0x102;
			}
		}
	}
	return;
}
