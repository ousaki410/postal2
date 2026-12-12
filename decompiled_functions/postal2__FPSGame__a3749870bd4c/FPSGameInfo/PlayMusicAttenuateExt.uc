Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.PlayMusicAttenuateExt'
function PlayMusicAttenuateExt()
{
	local @NULL Actor;

	// End:0x11F
	if(__NFUN_119__(Actor, none))
	{
		i = GetFreeSongInfo();
		SongInfos[i].RealHandle = Actor.PlayMusicAttenuate(Song, FadeInTime, Volume, Radius, Pitch, VolumeOverride,, bLegacy);
		// End:0x11C
		if(__NFUN_151__(SongInfos[i].RealHandle, 0))
		{
			SongInfos[i].Actor = Actor;
			SongInfos[i].Song = Song;
			SongInfos[i].Volume = Volume;
			SongInfos[i].Radius = Radius;
			SongInfos[i].Pitch = Pitch;
			SongInfos[i].VolumeOverride = VolumeOverride;
			SongInfos[i].bLegacy = bLegacy;
			handle = __NFUN_146__(i, 1);
		}		
	}
	else
	{
		__NFUN_232__("Didn't specify Actor");
	}
	return handle;
	return;
}
