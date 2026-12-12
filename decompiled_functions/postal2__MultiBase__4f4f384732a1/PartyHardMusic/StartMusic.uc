Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.PartyHardMusic.StartMusic'
simulated function StartMusic()
{
	// End:0x1B
	if(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		return;
	}
	// End:0x4C
	if(bAttenuate)
	{
		MusicHandle = PlayMusicAttenuate(SongName, FadeInTime, AttenuateVolume, AttenuateRadius, 1.0000000);		
	}
	else
	{
		MusicHandle = PlayMusic(SongName, FadeInTime);
	}
	// End:0x75
	if(__NFUN_155__(MusicHandle, 0))
	{
		bChannelInUse = true;
	}
	return;
}
