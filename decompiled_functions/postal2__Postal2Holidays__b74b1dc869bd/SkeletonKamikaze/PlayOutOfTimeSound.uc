Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonKamikaze.PlayOutOfTimeSound'
function PlayOutOfTimeSound()
{
	local float ReturnValue;

	i = __NFUN_167__(OutOfTimeSounds.Length);
	// End:0x4C
	if(__NFUN_119__(OutOfTimeSounds[i], none))
	{
		__NFUN_264__(OutOfTimeSounds[i], 5, 1.0000000, false, 300.0000000);
		return GetSoundDuration(OutOfTimeSounds[i]);
	}
	return 0.0000000;
	return;
}
