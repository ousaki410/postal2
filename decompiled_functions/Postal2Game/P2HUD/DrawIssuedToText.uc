Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawIssuedToText'
simulated function DrawIssuedToText()
{
	local @NULL Canvas;

	// End:0x5B
	if(__NFUN_123__(IssuedTo, ""))
	{
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.9800000, CanvasWidth)), __NFUN_171__(0.9300000, CanvasHeight), __NFUN_112__("Issued to ", IssuedTo), 0, true, 1);
	}
	return;
}
