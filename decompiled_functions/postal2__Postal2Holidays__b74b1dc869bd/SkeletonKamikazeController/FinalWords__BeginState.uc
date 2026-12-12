Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonKamikazeController.FinalWords.BeginState'
function BeginState()
{
	local float FinalWordsTime;

	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = Enemy;
	// End:0x73
	if(__NFUN_119__(SkeletonKamikaze, none))
	{
		FinalWordsTime = SkeletonKamikaze.PlayOutOfTimeSound();
		PlayAnimByDuration(FinalWordsAnim, __NFUN_171__(FinalWordsTime, float(2)), 0.1000000);
		__NFUN_280__(FinalWordsTime, false);
	}
	return;
}
