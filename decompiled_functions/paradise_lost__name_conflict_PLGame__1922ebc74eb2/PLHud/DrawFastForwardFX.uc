Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLHud.DrawFastForwardFX'
function DrawFastForwardFX()
{
	local @NULL Canvas;

	Canvas.CurX = 0.0000000;
	Canvas.CurY = 0.0000000;
	Canvas.Style = 5;
	Canvas.SetDrawColor(255, 255, 255);
	Canvas.__NFUN_466__(FastForwardEffect, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(Canvas.SizeX), float(Canvas.SizeY));
	Canvas.CurX = __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.0500000, CanvasWidth));
	Canvas.CurY = __NFUN_171__(0.0500000, CanvasHeight);
	Canvas.DrawIcon(FastForwardIcon, 1.0000000);
	return;
}
