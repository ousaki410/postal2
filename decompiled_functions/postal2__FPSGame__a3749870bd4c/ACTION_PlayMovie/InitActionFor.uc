Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_PlayMovie.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x123
	if(__NFUN_130__(__NFUN_123__(MovieFilename, ""), __NFUN_119__(Sound, none)))
	{
		// End:0x36
		foreach C.__NFUN_304__(Class'FPSGame.FPSPlayer', P)
		{
			// End:0x36
			break;			
		}		
		// End:0x123
		if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(P.myHUD, none)))
		{
			P.myHUD.PlayMovieScaled(MovieTexture(DynamicLoadObject("MovieTextures.Generic", Class'Engine.MovieTexture')), MovieFilename, 0.0000000, 0.0000000, 1.0000000, 1.0000000, false, false);
			C.GetSoundSource().__NFUN_264__(Sound, 3, 1.0000000);
			// End:0x123
			if(bWaitUntilFinished)
			{
				C.CurrentAction = self;
				C.__NFUN_280__(C.GetSoundSource().GetSoundDuration(Sound), false);
				bWait = true;
			}
		}
	}
	return bWait;
	return;
}
