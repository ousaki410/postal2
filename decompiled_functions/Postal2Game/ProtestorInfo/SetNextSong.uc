Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ProtestorInfo.SetNextSong'
function SetNextSong()
{
	// End:0x17
	if(bRandomizeSongOrder)
	{
		CurrentSongIndex = __NFUN_167__(Songs.Length);
	}
	// End:0x54
	if(__NFUN_130__(__NFUN_151__(Songs.Length, 0), __NFUN_119__(Songs[CurrentSongIndex].ThisSong, none)))
	{
		AmbientSound = Songs[CurrentSongIndex].ThisSong;		
	}
	else
	{
		AmbientSound = none;
	}
	// End:0x84
	if(__NFUN_129__(bRandomizeSongOrder))
	{
		__NFUN_165__(CurrentSongIndex);
		// End:0x84
		if(__NFUN_153__(CurrentSongIndex, Songs.Length))
		{
			CurrentSongIndex = 0;
		}
	}
	return;
}
