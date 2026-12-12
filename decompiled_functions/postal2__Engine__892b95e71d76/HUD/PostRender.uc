Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.PostRender'
simulated event PostRender()
{
	local @NULL Canvas;

	ws = bool(ConsoleCommand("get Postal2Game.P2GameInfo bWidescreenStretch"));
	// End:0xA9
	if(__NFUN_129__(PlayerOwner.bBehindView))
	{
		P = Pawn(PlayerOwner.ViewTarget);
		// End:0xA9
		if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(P.Weapon, none)))
		{
			P.Weapon.RenderOverlays(Canvas);
		}
	}
	DisplayMessages(Canvas);
	bHideCenterMessages = DrawLevelAction(Canvas);
	// End:0xFF
	if(__NFUN_130__(__NFUN_129__(bHideCenterMessages), __NFUN_177__(PlayerOwner.ProgressTimeOut, Level.TimeSeconds)))
	{
		DisplayProgressMessage(Canvas);
	}
	// End:0x10E
	if(bBadConnectionAlert)
	{
		DisplayBadConnectionAlert();
	}
	// End:0x157
	if(bShowDebugInfo)
	{
		YPos = 5.0000000;
		UseSmallFont(Canvas);
		PlayerOwner.ViewTarget.DisplayDebug(Canvas, YL, YPos);		
	}
	else
	{
		H = self;
		J0x15E:

		// End:0x194 [Loop If]
		if(__NFUN_119__(H, none))
		{
			H.DrawHUD(Canvas);
			H = H.nextHUD;
			// [Loop Continue]
			goto J0x15E;
		}
	}
	// End:0x3C7
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(TextureMovie, none), __NFUN_119__(TextureMovie.Movie, none)), TextureMovie.Movie.IsPlaying()))
	{
		// End:0x1EF
		if(TexMovieTranslucent)
		{
			Canvas.Style = 3;			
		}
		else
		{
			Canvas.Style = 1;
		}
		Canvas.SetDrawColor(255, 255, 255);
		X1 = 0.0000000;
		Y1 = 0.0000000;
		// End:0x259
		if(__NFUN_124__(TextureMovie.MovieFilename, "pigeons.roq"))
		{
			MovieAspect = 1.3333330;			
		}
		else
		{
			MovieAspect = 1.7777770;
		}
		// End:0x2E9
		if(__NFUN_177__(MovieAspect, PlayerOwner.GetAspectRatio()))
		{
			X2 = float(Canvas.SizeX);
			Y1 = __NFUN_172__(__NFUN_175__(float(Canvas.SizeY), __NFUN_172__(float(Canvas.SizeX), MovieAspect)), 2.0000000);
			Y2 = __NFUN_175__(float(Canvas.SizeY), Y1);			
		}
		else
		{
			Y2 = float(Canvas.SizeY);
			X1 = __NFUN_172__(__NFUN_175__(float(Canvas.SizeX), __NFUN_171__(MovieAspect, Y2)), 2.0000000);
			X2 = __NFUN_175__(float(Canvas.SizeX), X1);
		}
		Canvas.SetPos(X1, Y1);
		Canvas.__NFUN_466__(TextureMovie, __NFUN_175__(X2, X1), __NFUN_175__(Y2, Y1), 0.0000000, 0.0000000, float(TextureMovie.Movie.GetWidth()), float(TextureMovie.Movie.GetHeight()));
	}
	// End:0x4A6
	if(bCinematicView)
	{
		Canvas.Style = 1;
		Canvas.SetDrawColor(0, 0, 0);
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', Canvas.ClipX, __NFUN_171__(Canvas.ClipY, 0.1000000));
		Canvas.SetPos(0.0000000, __NFUN_171__(Canvas.ClipY, 0.9000000));
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', Canvas.ClipX, __NFUN_171__(Canvas.ClipY, 0.1000000));
	}
	return;
}
