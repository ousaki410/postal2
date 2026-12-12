Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.RenderMsgBody'
function RenderMsgBody()
{
	local @NULL Canvas;

	// End:0x66
	if(__NFUN_177__(ViewportOwner.Actor.Level.TimeSecondsAlways, MsgFlashTime))
	{
		bMsgFlashOn = __NFUN_129__(bMsgFlashOn);
		MsgFlashTime = __NFUN_174__(ViewportOwner.Actor.Level.TimeSecondsAlways, MsgFlashRate);
	}
	// End:0xCF
	if(__NFUN_130__(bMsgFlashOn, bEnableRender))
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(MsgX, Canvas.ClipX), __NFUN_171__(MsgY, Canvas.ClipY), Message, 0, false, 2);
	}
	return;
}
