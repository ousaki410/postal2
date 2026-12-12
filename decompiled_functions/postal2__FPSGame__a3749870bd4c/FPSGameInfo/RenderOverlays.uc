Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.RenderOverlays'
event RenderOverlays()
{
	local @NULL Canvas;

	Canvas.Font = Canvas.SmallFont;
	Canvas.Style = 1;
	Canvas.SetDrawColor(255, 0, 0);
	Canvas.__NFUN_464__("TEST", DebugTextIndent, DebugTextHeight);
	DebugTextX = 4.0000000;
	DebugTextY = __NFUN_174__(4.0000000, DebugTextHeight);
	DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__("FPSGameInfo (class = ", string(Class)), ")"));
	DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("StasisPawns/LivePawns: ", string(StasisPawns)), "/"), string(LivePawns)), " = "), string(__NFUN_145__(StasisPawns, LivePawns))), "%"), 1);
	DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__("MaxStasisPercent: ", string(MaxStasisPercent)), "%"), 1);
	DrawTextDebug(Canvas, "");
	return;
}
