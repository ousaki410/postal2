Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.DrawScaled'
function DrawScaled()
{
	local @NULL Canvas;

	// End:0x39
	if(bAlpha)
	{
		Canvas.Style = 5;
		Canvas.SetDrawColor(255, 255, 255, byte(Alpha));		
	}
	else
	{
		Canvas.Style = 1;
		Canvas.SetDrawColor(255, 255, 255, 255);
	}
	NearestFourByThree = GetPlayer().GetFourByThreeResolution(Canvas);
	offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, NearestFourByThree), float(2));
	NewScaleX = __NFUN_172__(NearestFourByThree, float(BackgroundTex.USize));
	// End:0x105
	if(bPositionByCenter)
	{
		BackX = __NFUN_175__(BackX, float(__NFUN_145__(Tex.USize, 2)));
		BackY = __NFUN_175__(BackY, float(__NFUN_145__(Tex.VSize, 2)));
	}
	// End:0x1DA
	if(bEnableRender)
	{
		// End:0x14A
		if(__NFUN_129__(bPositionByCenter))
		{
			Canvas.SetPos(__NFUN_174__(offsetX, __NFUN_171__(BackX, NewScaleX)), __NFUN_171__(BackY, ScaleY));			
		}
		else
		{
			Canvas.SetPos(__NFUN_171__(BackX, NewScaleX), __NFUN_171__(BackY, ScaleY));
		}
		Canvas.__NFUN_466__(Tex, __NFUN_171__(float(Tex.USize), NewScaleX), __NFUN_171__(float(Tex.VSize), ScaleY), 0.0000000, 0.0000000, float(Tex.USize), float(Tex.VSize));
	}
	return;
}
