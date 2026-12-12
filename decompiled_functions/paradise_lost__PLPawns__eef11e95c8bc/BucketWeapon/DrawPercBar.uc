Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.DrawPercBar'
simulated function DrawPercBar()
{
	local @NULL Canvas;

	Canvas.Style = 5;
	Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(width, float(2))), ScreenY);
	Canvas.SetDrawColor(0, 0, 0, byte(__NFUN_171__(float(Fore.A), 0.7500000)));
	// End:0x9A
	if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
	{
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', width, Height);
	}
	InnerWidth = __NFUN_175__(width, __NFUN_171__(float(2), Border));
	InnerHeight = __NFUN_175__(Height, __NFUN_171__(float(2), Border));
	Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(InnerWidth, float(2))), __NFUN_174__(ScreenY, Border));
	Canvas.DrawColor = Fore;
	// End:0x14B
	if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
	{
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', __NFUN_171__(InnerWidth, perc), InnerHeight);
	}
	return;
}
