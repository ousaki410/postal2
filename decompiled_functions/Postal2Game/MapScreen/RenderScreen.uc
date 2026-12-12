Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	// End:0x5F8
	if(bEnableRender)
	{
		ScaleX = __NFUN_172__(Canvas.ClipX, float(BackgroundTex.USize));
		ScaleY = __NFUN_172__(Canvas.ClipY, float(BackgroundTex.VSize));
		Canvas.Style = 5;
		// End:0xCD
		if(__NFUN_129__(bFancyMapFade))
		{
			// End:0x92
			if(__NFUN_151__(0, 0))
			{
				Canvas.SetDrawColor(255, 255, 255, 100);				
			}
			else
			{
				Canvas.SetDrawColor(255, 255, 255, 255);
			}
			MapScale = 1.0000000;
			MapX = 0.0000000;
			MapY = 0.0000000;			
		}
		else
		{
			Canvas.SetDrawColor(255, 255, 255, byte(FadeAlpha));
			MapScale = __NFUN_174__(0.5000000, __NFUN_171__(__NFUN_172__(FadeAlpha, float(255)), 0.5000000));
			MapX = __NFUN_172__(__NFUN_175__(float(Canvas.SizeX), __NFUN_171__(float(Canvas.SizeX), MapScale)), float(2));
			MapY = __NFUN_172__(__NFUN_175__(float(Canvas.SizeY), __NFUN_171__(float(Canvas.SizeY), MapScale)), 1.5000000);
		}
		// End:0x1A3
		if(__NFUN_180__(__NFUN_172__(Canvas.ClipX, Canvas.ClipY), 1.2500000))
		{
			bEnableWidescreenStretch = true;
		}
		NearestFourByThree = __NFUN_171__(1.3333334, __NFUN_171__(float(Canvas.SizeY), MapScale));
		offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, NearestFourByThree), float(2));
		// End:0x25E
		if(__NFUN_129__(bEnableWidescreenStretch))
		{
			Canvas.SetPos(0.0000000, 0.0000000);
			// End:0x242
			if(__NFUN_177__(float(Canvas.SizeX), NearestFourByThree))
			{
				Canvas.SetPos(offsetX, MapY);				
			}
			else
			{
				Canvas.SetPos(MapX, MapY);
			}			
		}
		else
		{
			Canvas.SetPos(MapX, MapY);
		}
		// End:0x2DC
		if(__NFUN_129__(bEnableWidescreenStretch))
		{
			Canvas.__NFUN_466__(BackgroundTex, NearestFourByThree, __NFUN_171__(float(Canvas.SizeY), MapScale), 0.0000000, 0.0000000, float(BackgroundTex.USize), float(BackgroundTex.VSize));			
		}
		else
		{
			Canvas.__NFUN_466__(BackgroundTex, __NFUN_171__(float(Canvas.SizeX), MapScale), __NFUN_171__(float(Canvas.SizeY), MapScale), 0.0000000, 0.0000000, float(BackgroundTex.USize), float(BackgroundTex.VSize));
		}
		S = 0;
		J0x34C:

		// End:0x5E4 [Loop If]
		if(__NFUN_150__(S, SpritesNextUnused))
		{
			Tex = Sprites[S].Tex;
			// End:0x5DA
			if(__NFUN_130__(__NFUN_119__(Tex, none), __NFUN_155__(int(Sprites[S].Status), int(0))))
			{
				// End:0x3D8
				if(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(Sprites[S].Status), int(2)), bFadeScreen), bGoFast))
				{
					Alpha = 255.0000000;					
				}
				else
				{
					Alpha = FadeAlpha;
				}
				// End:0x3F7
				if(bFancyMapFade)
				{
					Alpha = FadeAlpha;
				}
				Canvas.SetDrawColor(255, 255, 255, byte(Alpha));
				// End:0x50A
				if(__NFUN_129__(bEnableWidescreenStretch))
				{
					MapX = offsetX;
					Canvas.SetPos(__NFUN_174__(__NFUN_171__(1.3333334, __NFUN_171__(__NFUN_171__(Sprites[S].X, ScaleY), MapScale)), MapX), __NFUN_174__(__NFUN_171__(__NFUN_171__(Sprites[S].Y, ScaleY), MapScale), MapY));
					Canvas.__NFUN_466__(Tex, __NFUN_171__(__NFUN_171__(1.3333334, __NFUN_171__(float(Tex.USize), ScaleY)), MapScale), __NFUN_171__(__NFUN_171__(float(Tex.VSize), ScaleY), MapScale), 0.0000000, 0.0000000, float(Tex.USize), float(Tex.VSize));
					// [Explicit Continue]
					goto J0x5DA;
				}
				Canvas.SetPos(__NFUN_174__(__NFUN_171__(__NFUN_171__(Sprites[S].X, ScaleX), MapScale), MapX), __NFUN_174__(__NFUN_171__(__NFUN_171__(Sprites[S].Y, ScaleY), MapScale), MapY));
				Canvas.__NFUN_466__(Tex, __NFUN_171__(__NFUN_171__(float(Tex.USize), ScaleX), MapScale), __NFUN_171__(__NFUN_171__(float(Tex.VSize), ScaleY), MapScale), 0.0000000, 0.0000000, float(Tex.USize), float(Tex.VSize));
			}
			J0x5DA:

			__NFUN_165__(S);
			// [Loop Continue]
			goto J0x34C;
		}
		// End:0x5F8
		if(bDrawTrail)
		{
			DrawTrail(Canvas);
		}
	}
	return;
}
