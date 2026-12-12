Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.PlayMilkingSound'
function PlayMilkingSound()
{
	local float DeltaTime;

	// End:0x33
	if(__NFUN_181__(MilkSoundDuration, float(0)))
	{
		__NFUN_184__(MilkSoundTime, DeltaTime);
		// End:0x33
		if(__NFUN_177__(MilkSoundTime, MilkSoundDuration))
		{
			MilkSoundDuration = 0.0000000;
		}
	}
	// End:0x87
	if(__NFUN_180__(MilkSoundDuration, float(0)))
	{
		i = __NFUN_167__(MilkingSounds.Length);
		MilkSoundDuration = GetSoundDuration(MilkingSounds[i]);
		MilkSoundTime = 0.0000000;
		Instigator.__NFUN_264__(MilkingSounds[i]);
	}
	return;
}
