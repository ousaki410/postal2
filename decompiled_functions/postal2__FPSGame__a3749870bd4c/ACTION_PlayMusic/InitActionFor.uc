Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_PlayMusic.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x119
	if(__NFUN_123__(Song, ""))
	{
		// End:0xAA
		if(bAffectAllPlayers)
		{
			A = C.Level.ControllerList;
			J0x32:

			// End:0xA7 [Loop If]
			if(__NFUN_119__(A, none))
			{
				// End:0x90
				if(A.__NFUN_303__('PlayerController'))
				{
					C.SongHandle = FPSGameInfo(C.Level.Game).PlayMusicExt(Song, FadeInSongTime);
				}
				A = A.nextController;
				// [Loop Continue]
				goto J0x32;
			}			
		}
		else
		{
			P = PlayerController(C.GetInstigator().Controller);
			// End:0xDA
			if(__NFUN_114__(P, none))
			{
				return false;
			}
			C.SongHandle = FPSGameInfo(C.Level.Game).PlayMusicExt(Song, FadeInSongTime);
		}
	}
	return false;
	return;
}
