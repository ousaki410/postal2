Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawHudMsgs'
function DrawHudMsgs()
{
	local @NULL Canvas;

	// End:0x7C
	if(__NFUN_123__(PopupHudMsg.Msg, ""))
	{
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(PopupHudMsg.X, CanvasWidth)), __NFUN_171__(PopupHudMsg.Y, CanvasHeight), PopupHudMsg.Msg, PopupHudMsg.FontSize, PopupHudMsg.bPlain, PopupHudMsg.JustifyFromX);
	}
	// End:0x170
	if(__NFUN_151__(HudMsgs.Length, 0))
	{
		// End:0x16A
		if(__NFUN_177__(HudMsgsEndTime, Level.TimeSeconds))
		{
			i = 0;
			J0xA7:

			// End:0x167 [Loop If]
			if(__NFUN_150__(i, HudMsgs.Length))
			{
				// End:0x15D
				if(__NFUN_123__(HudMsgs[i].Msg, ""))
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(HudMsgs[i].X, CanvasWidth)), __NFUN_171__(HudMsgs[i].Y, CanvasHeight), HudMsgs[i].Msg, HudMsgs[i].FontSize, HudMsgs[i].bPlain, HudMsgs[i].JustifyFromX);
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xA7;
			}			
		}
		else
		{
			DeleteHudMsgs();
		}
	}
	return;
}
