Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.VoteScreen.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	// End:0x33
	if(__NFUN_180__(__NFUN_172__(Canvas.ClipX, Canvas.ClipY), 1.2500000))
	{
		bEnableWidescreenStretch = true;		
	}
	else
	{
		bEnableWidescreenStretch = false;
	}
	super.RenderScreen(Canvas);
	i = 0;
	J0x4D:

	// End:0xB7 [Loop If]
	if(__NFUN_152__(i, PunchCount))
	{
		DrawScaled(Canvas, Punches[i].Tex, Holes[Punches[i].hole].X, Holes[Punches[i].hole].Y);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4D;
	}
	// End:0x100
	if(__NFUN_129__(bEnableWidescreenStretch))
	{
		DrawScaled(Canvas, Punches[0].Tex, ViewportOwner.WindowsMouseX, __NFUN_172__(ViewportOwner.WindowsMouseY, ScaleY), true);		
	}
	else
	{
		DrawScaled(Canvas, Punches[0].Tex, __NFUN_172__(ViewportOwner.WindowsMouseX, ScaleX), __NFUN_172__(ViewportOwner.WindowsMouseY, ScaleY), true);
	}
	return;
}
