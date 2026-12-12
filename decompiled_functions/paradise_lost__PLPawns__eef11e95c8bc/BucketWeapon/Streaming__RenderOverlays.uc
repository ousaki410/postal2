Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.Streaming.RenderOverlays'
simulated function RenderOverlays()
{
	local @NULL Canvas;

	// End:0xF7
	if(__NFUN_130__(__NFUN_119__(MilkingCow, none), __NFUN_177__(MilkingCow.CowMilkMax, float(0))))
	{
		ScreenX = float(__NFUN_145__(Canvas.SizeX, 2));
		ScreenY = float(__NFUN_145__(__NFUN_144__(Canvas.SizeY, 4), 5));
		width = float(__NFUN_145__(Canvas.SizeX, 4));
		Height = float(__NFUN_145__(Canvas.SizeY, 20));
		Border = 2.0000000;
		perc = __NFUN_172__(MilkingCow.CowMilk, MilkingCow.CowMilkMax);
		DrawPercBar(Canvas, ScreenX, ScreenY, width, Height, Border, ProgressBarColor, perc);
		super(P2Weapon).RenderOverlays(Canvas);
	}
	return;
}
