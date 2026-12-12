Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PickScreen.WaitForPick.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	super(P2Screen).RenderScreen(Canvas);
	// End:0x47
	if(__NFUN_176__(ViewportOwner.WindowsMouseX, __NFUN_172__(Canvas.ClipX, float(2))))
	{
		// End:0x44
		if(__NFUN_129__(bOnLeft))
		{
			UpdateLights(true);
		}		
	}
	else
	{
		// End:0x59
		if(__NFUN_129__(bOnRight))
		{
			UpdateLights(false);
		}
	}
	Canvas.Font = Canvas.SmallFont;
	Canvas.Style = 1;
	Canvas.SetDrawColor(255, 0, 0);
	DrawScaled(Canvas, Cursor, __NFUN_172__(ViewportOwner.WindowsMouseX, ScaleX), __NFUN_172__(ViewportOwner.WindowsMouseY, ScaleY), true);
	return;
}
