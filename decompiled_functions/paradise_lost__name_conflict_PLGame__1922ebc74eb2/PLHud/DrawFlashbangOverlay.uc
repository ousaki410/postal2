Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLHud.DrawFlashbangOverlay'
function DrawFlashbangOverlay()
{
	local @NULL Canvas;

	FlashbangTime = __NFUN_175__(Level.TimeSeconds, FlashbangStartTime);
	// End:0xE1
	if(__NFUN_176__(FlashbangTime, 1.0000000))
	{
		Canvas.SetDrawColor(255, 255, 255, byte(__NFUN_175__(float(256), __NFUN_172__(__NFUN_171__(float(255), FlashbangTime), 1.0000000))));
		Canvas.Style = 5;
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.__NFUN_466__(FlashbangFill, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(FlashbangFill.USize), float(FlashbangFill.VSize));
	}
	// End:0x193
	if(__NFUN_176__(FlashbangTime, __NFUN_175__(7.5000000, 1.0000000)))
	{
		Canvas.SetDrawColor(255, 255, 255, 0);
		Canvas.Style = 1;
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.__NFUN_466__(FlashbangOverlay, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(FlashbangOverlay.USize), float(FlashbangOverlay.VSize));
	}
	// End:0x26E
	if(__NFUN_179__(FlashbangTime, __NFUN_175__(7.5000000, 1.0000000)))
	{
		Canvas.SetDrawColor(255, 255, 255, byte(__NFUN_175__(float(256), __NFUN_172__(__NFUN_171__(float(255), __NFUN_175__(FlashbangTime, __NFUN_175__(7.5000000, 1.0000000))), 1.0000000))));
		Canvas.Style = 5;
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.__NFUN_466__(FlashbangOverlay, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(FlashbangOverlay.USize), float(FlashbangOverlay.VSize));
	}
	// End:0x29C
	if(__NFUN_177__(FlashbangTime, 7.5000000))
	{
		FlashbangStartTime = 0.0000000;
		OurPlayer.RemoveCameraEffect(FlashbangEffect);
	}
	Canvas.Style = 1;
	return;
}
