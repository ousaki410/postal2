Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.RestoreMusicAfterAudioReboot'
function RestoreMusicAfterAudioReboot()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x152 [Loop If]
	if(__NFUN_150__(i, 9))
	{
		// End:0x148
		if(__NFUN_132__(__NFUN_151__(SongInfos[i].RealHandle, 0), __NFUN_154__(SongInfos[i].RealHandle, -1)))
		{
			// End:0x8A
			if(__NFUN_114__(SongInfos[i].Actor, none))
			{
				SongInfos[i].RealHandle = PlayMusic(SongInfos[i].Song, 0.1000000);				
			}
			else
			{
				SongInfos[i].RealHandle = SongInfos[i].Actor.PlayMusicAttenuate(SongInfos[i].Song, 0.1000000, SongInfos[i].Volume, SongInfos[i].Radius, SongInfos[i].Pitch, SongInfos[i].VolumeOverride,, SongInfos[i].bLegacy);
			}
			// End:0x148
			if(__NFUN_154__(SongInfos[i].RealHandle, 0))
			{
				SongInfos[i].RealHandle = -1;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
