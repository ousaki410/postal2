Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	// End:0x22F
	if(__NFUN_130__(__NFUN_119__(BackgroundTex, none), bEnableRender))
	{
		RenderTilingBackground(Canvas);
		// End:0x113
		if(bStretch)
		{
			ScaleX = __NFUN_172__(Canvas.ClipX, float(BackgroundTex.USize));
			ScaleY = __NFUN_172__(Canvas.ClipY, float(BackgroundTex.VSize));
			Canvas.Style = 1;
			Canvas.SetDrawColor(255, 255, 255);
			Canvas.SetPos(0.0000000, 0.0000000);
			Canvas.__NFUN_466__(BackgroundTex, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(BackgroundTex.USize), float(BackgroundTex.VSize));			
		}
		else
		{
			NearestFourByThree = __NFUN_171__(1.3333334, float(__NFUN_144__(Canvas.SizeY, 1)));
			offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, NearestFourByThree), float(2));
			ScaleX = __NFUN_172__(Canvas.ClipX, float(BackgroundTex.USize));
			ScaleY = __NFUN_172__(Canvas.ClipY, float(BackgroundTex.VSize));
			Canvas.Style = 1;
			Canvas.SetDrawColor(255, 255, 255);
			Canvas.SetPos(offsetX, 0.0000000);
			Canvas.__NFUN_466__(BackgroundTex, NearestFourByThree, float(Canvas.SizeY), 0.0000000, 0.0000000, float(BackgroundTex.USize), float(BackgroundTex.VSize));
		}
	}
	return;
}
