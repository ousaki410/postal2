Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawPercBarDebug'
simulated function DrawPercBarDebug()
{
	local @NULL Canvas;

	Canvas.Style = 5;
	// End:0x43
	if(bCenter)
	{
		Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(width, float(2))), ScreenY);		
	}
	else
	{
		Canvas.SetPos(ScreenX, ScreenY);
	}
	Canvas.SetDrawColor(0, 0, 0, byte(__NFUN_171__(float(Fore.A), 0.7500000)));
	// End:0xBF
	if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
	{
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', width, Height);
	}
	InnerWidth = __NFUN_175__(width, __NFUN_171__(float(2), Border));
	InnerHeight = __NFUN_175__(Height, __NFUN_171__(float(2), Border));
	// End:0x128
	if(bCenter)
	{
		Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(InnerWidth, float(2))), __NFUN_174__(ScreenY, Border));		
	}
	else
	{
		Canvas.SetPos(__NFUN_174__(ScreenX, Border), __NFUN_174__(ScreenY, Border));
	}
	Canvas.DrawColor = Fore;
	// End:0x1A3
	if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
	{
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', __NFUN_171__(InnerWidth, perc), InnerHeight);
	}
	return;
}
