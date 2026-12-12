Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.Split'
function Split()
{
	local string strSplit;

	iNext = 0;
	iIter = 0;
	iDelimLen = __NFUN_125__(strDelimiter);
	J0x1B:

	iNext = __NFUN_126__(strSplit, strDelimiter);
	// End:0x4A
	if(__NFUN_151__(iNext, -1))
	{
		iLen = iNext;		
	}
	else
	{
		iLen = __NFUN_125__(strSplit);
	}
	astr.Length = __NFUN_146__(iIter, 1);
	astr[iIter] = trim(__NFUN_128__(strSplit, iLen), " ");
	iIter = astr.Length;
	strSplit = __NFUN_234__(strSplit, __NFUN_147__(__NFUN_147__(__NFUN_125__(strSplit), iLen), iDelimLen));
	// End:0x1B
	if(!(__NFUN_154__(iNext, -1)))
		goto J0x1B;
	return astr;
	return;
}
