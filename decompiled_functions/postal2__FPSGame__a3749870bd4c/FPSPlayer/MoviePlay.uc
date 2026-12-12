Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPlayer.MoviePlay'
exec function MoviePlay()
{
	local string MovieName;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("PlayMovie: MovieName=", MovieName), ", bDirect="), string(bDirect)));
	// End:0x5C
	if(bDirect)
	{
		myHUD.PlayMovieDirect(MovieName, 0, 0, false, false);		
	}
	else
	{
		myHUD.PlayMovieScaled(MovieTexture(DynamicLoadObject("MovieTextures.Generic", Class'Engine.MovieTexture')), MovieName, 0.0000000, 0.0000000, 1.0000000, 1.0000000, false, false);
		ViewTarget.__NFUN_264__(Sound(DynamicLoadObject("Movies.Movie_EndOfDay2", Class'Engine.Sound')));
	}
	return;
}
