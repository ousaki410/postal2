Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_StopMusic.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xF3
	if(bAffectAllPlayers)
	{
		A = C.Level.ControllerList;
		J0x26:

		// End:0xF0 [Loop If]
		if(__NFUN_119__(A, none))
		{
			// End:0xD9
			if(A.__NFUN_303__('PlayerController'))
			{
				// End:0x7C
				if(bStopAllMusic)
				{
					FPSGameInfo(C.Level.Game).StopAllMusicExt(FadeOutSongTime);					
				}
				else
				{
					// End:0xD9
					if(__NFUN_155__(C.SongHandle, 0))
					{
						FPSGameInfo(C.Level.Game).StopMusicExt(C.SongHandle, FadeOutSongTime);
						C.SongHandle = 0;
					}
				}
			}
			A = A.nextController;
			// [Loop Continue]
			goto J0x26;
		}		
	}
	else
	{
		P = PlayerController(C.GetInstigator().Controller);
		// End:0x123
		if(__NFUN_114__(P, none))
		{
			return false;
		}
		// End:0x15A
		if(bStopAllMusic)
		{
			FPSGameInfo(C.Level.Game).StopAllMusicExt(FadeOutSongTime);			
		}
		else
		{
			// End:0x1B7
			if(__NFUN_155__(C.SongHandle, 0))
			{
				FPSGameInfo(C.Level.Game).StopMusicExt(C.SongHandle, FadeOutSongTime);
				C.SongHandle = 0;
			}
		}
	}
	return false;
	return;
}
