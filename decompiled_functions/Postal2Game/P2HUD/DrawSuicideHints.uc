Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawSuicideHints'
simulated function DrawSuicideHints()
{
	local @NULL Canvas;

	MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.8500000, CanvasHeight), SuicideHintMajor, 2, false, 2);
	// End:0x88
	if(false)
	{
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.8900000, CanvasHeight), SuicideHintMajorAlt, 2, false, 2);
	}
	MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(0.9300000, CanvasHeight), SuicideHintMinor, 2, false, 2);
	return;
}
