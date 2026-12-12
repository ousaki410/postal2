Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.DrawPercBar'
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
