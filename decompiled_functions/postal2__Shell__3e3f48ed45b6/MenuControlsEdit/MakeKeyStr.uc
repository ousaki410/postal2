Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.MakeKeyStr'
function MakeKeyStr()
{
	local @NULL bind;

	iIter = 0;
	J0x07:

	// End:0xD8 [Loop If]
	if(__NFUN_150__(iIter, bind.astrKeys.Length))
	{
		// End:0x66
		if(__NFUN_151__(iIter, 0))
		{
			// End:0x53
			if(__NFUN_150__(iIter, __NFUN_147__(bind.astrKeys.Length, 1)))
			{
				Str = __NFUN_112__(Str, ", ");				
			}
			else
			{
				Str = __NFUN_112__(Str, " or ");
			}
		}
		Str = __NFUN_112__(Str, bind.astrKeys[iIter]);
		// End:0xCE
		if(__NFUN_151__(__NFUN_125__(aBaselines[bind.aiKeys[iIter]]), 0))
		{
			Str = __NFUN_112__(__NFUN_112__(__NFUN_168__(Str, "("), aBaselines[bind.aiKeys[iIter]]), ")");
		}
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x07;
	}
	return Str;
	return;
}
