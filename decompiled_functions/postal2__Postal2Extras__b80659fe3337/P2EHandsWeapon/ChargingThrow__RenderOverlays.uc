Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EHandsWeapon.ChargingThrow.RenderOverlays'
simulated function RenderOverlays()
{
	local @NULL Canvas;

	ScreenX = float(__NFUN_145__(Canvas.SizeX, 2));
	ScreenY = float(__NFUN_145__(__NFUN_144__(Canvas.SizeY, 4), 5));
	width = float(__NFUN_145__(Canvas.SizeX, 4));
	Height = float(__NFUN_145__(Canvas.SizeY, 20));
	Border = 2.0000000;
	perc = __NFUN_172__(__NFUN_175__(Level.TimeSeconds, ChargeStart), 1.0000000);
	DrawPercBar(Canvas, ScreenX, ScreenY, width, Height, Border, ProgressBarColor, perc);
	super(P2Weapon).RenderOverlays(Canvas);
	return;
}
