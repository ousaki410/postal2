Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawSkipMessage'
function DrawSkipMessage()
{
	local @NULL Canvas;

	// End:0x7A
	if(__NFUN_122__(CantSkipHint, ""))
	{
		CantSkipHint = OurPlayer.GetCurrentSceneManager().CantSkipMessage[__NFUN_167__(OurPlayer.GetCurrentSceneManager().CantSkipMessage.Length)];
		// End:0x66
		if(__NFUN_122__(CantSkipHint, ""))
		{
			CantSkipHint = CantSkipHints[__NFUN_167__(CantSkipHints.Length)];
		}
		CantSkipTime = Level.TimeSeconds;
	}
	// End:0xAA
	if(__NFUN_176__(__NFUN_174__(__NFUN_174__(CantSkipTime, 5.0000000), 1.0000000), Level.TimeSeconds))
	{
		CantSkipHint = "";
		return;
	}
	// End:0xFC
	if(__NFUN_176__(__NFUN_174__(CantSkipTime, 5.0000000), Level.TimeSeconds))
	{
		FadeOut = __NFUN_172__(__NFUN_171__(255.0000000, __NFUN_175__(__NFUN_175__(Level.TimeSeconds, CantSkipTime), 5.0000000)), 1.0000000);		
	}
	else
	{
		FadeOut = 0.0000000;
	}
	X = __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth));
	Y = __NFUN_171__(0.8000000, CanvasHeight);
	MyFont.DrawTextEx(Canvas, CanvasWidth, X, Y, CantSkipHint, 1, false, 2);
	return;
}
