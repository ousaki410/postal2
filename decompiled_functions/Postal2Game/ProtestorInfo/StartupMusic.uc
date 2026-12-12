Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ProtestorInfo.StartupMusic'
function StartupMusic()
{
	// End:0x57
	if(__NFUN_123__(Music, ""))
	{
		EndMusic();
		MusicHandle = FPSGameInfo(Level.Game).PlayMusicAttenuateExt(self, Music, MusicFadeInTime, MusicVolume, MusicRadius, float(__NFUN_145__(int(SoundPitch), 64)));
	}
	SetNextSong();
	// End:0x73
	if(__NFUN_152__(Songs.Length, 1))
	{
		__NFUN_113__('None');		
	}
	else
	{
		__NFUN_113__('Playing');
	}
	return;
}
