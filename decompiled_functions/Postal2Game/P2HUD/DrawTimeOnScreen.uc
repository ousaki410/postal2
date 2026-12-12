Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawTimeOnScreen'
simulated function DrawTimeOnScreen()
{
	local @NULL C;

	// End:0x87
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(P2GameInfoSingle(Level.Game), none), __NFUN_114__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(P2GameInfoSingle(Level.Game).bDrawTime)), __NFUN_129__(P2GameInfoSingle(Level.Game).bReadyToDrawTime)))
	{
		return;
	}
	Elapsed = P2GameInfoSingle(Level.Game).TheGameState.GetTimeElapsed();
	Hours = int(__NFUN_172__(Elapsed, float(3600)));
	Minutes = int(__NFUN_172__(__NFUN_175__(Elapsed, float(__NFUN_144__(Hours, 3600))), float(60)));
	Seconds = int(__NFUN_175__(__NFUN_175__(Elapsed, float(__NFUN_144__(Hours, 3600))), float(__NFUN_144__(Minutes, 60))));
	Excess = float(__NFUN_146__(__NFUN_146__(__NFUN_144__(Hours, 3600), __NFUN_144__(Minutes, 60)), Seconds));
	Centi = int(__NFUN_171__(__NFUN_175__(Elapsed, Excess), float(100)));
	FinalOut = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(LZero(Hours, 2), ":"), LZero(Minutes, 2)), ":"), LZero(Seconds, 2)), "."), LZero(Centi, 2));
	MyFont.TextColor = WhiteColor;
	MyFont.DrawTextEx(C, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.0500000, CanvasWidth)), __NFUN_171__(0.9300000, CanvasHeight), FinalOut, 1, true, 0);
	MyFont.TextColor = MyFont.default.TextColor;
	return;
}
