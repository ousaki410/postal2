Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.PlayMovieScaled'
function PlayMovieScaled()
{
	local @NULL InMovie;

	StopMovie();
	// End:0x1E
	if(__NFUN_176__(Top, float(0)))
	{
		Top = 0.0000000;
	}
	// End:0x36
	if(__NFUN_177__(Top, float(1)))
	{
		Top = 1.0000000;
	}
	// End:0x4E
	if(__NFUN_176__(Left, float(0)))
	{
		Left = 0.0000000;
	}
	// End:0x66
	if(__NFUN_177__(Left, float(1)))
	{
		Left = 1.0000000;
	}
	// End:0x7E
	if(__NFUN_176__(Bottom, float(0)))
	{
		Bottom = 0.0000000;
	}
	// End:0x96
	if(__NFUN_177__(Bottom, float(1)))
	{
		Bottom = 1.0000000;
	}
	// End:0xAE
	if(__NFUN_176__(Right, float(0)))
	{
		Right = 0.0000000;
	}
	// End:0xC6
	if(__NFUN_177__(Right, float(1)))
	{
		Right = 1.0000000;
	}
	TexMovieTop = Top;
	TexMovieLeft = Left;
	TexMovieBottom = Bottom;
	TexMovieRight = Right;
	TexMovieTranslucent = Translucent;
	// End:0x11F
	if(__NFUN_122__(MovieFilename, ""))
	{
		MovieFilename = TextureMovie.MovieFilename;
	}
	TextureMovie = InMovie;
	TextureMovie.InitializeMovie();
	TextureMovie.Movie.Play(MovieFilename, UseSound, LoopMovie);
	TextureMovie.MovieFilename = MovieFilename;
	return;
}
