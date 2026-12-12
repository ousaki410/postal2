Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.BeforePaint'
function BeforePaint()
{
	local @NULL Canvas;

	// End:0xA5
	if(bDarkenBackground)
	{
		Canvas.Style = 5;
		Canvas.SetDrawColor(255, 255, 255, 128);
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.__NFUN_466__(Texture'UWindow.BlackTexture', float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(Texture'UWindow.BlackTexture'.USize), float(Texture'UWindow.BlackTexture'.VSize));
	}
	// End:0x2AB
	if(bDoJitter)
	{
		// End:0x133
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(GetLevel().Game), none), __NFUN_119__(P2GameInfoSingle(GetLevel().Game).GetPlayer(), none)), __NFUN_181__(P2GameInfoSingle(GetLevel().Game).GetPlayer().CatnipUseTime, float(0))))
		{
			JitterDuration = __NFUN_172__(default.JitterDuration, float(10));			
		}
		else
		{
			JitterDuration = default.JitterDuration;
		}
		Elapsed = __NFUN_175__(Root.GetLevel().TimeSecondsAlways, JitterStartTime);
		// End:0x2AB
		if(__NFUN_132__(__NFUN_176__(Elapsed, JitterDuration), __NFUN_129__(bJitterRestored)))
		{
			JitterPercent = __NFUN_172__(Elapsed, JitterDuration);
			// End:0x1AB
			if(__NFUN_176__(JitterPercent, 0.0000000))
			{
				JitterPercent = 0.0000000;
			}
			// End:0x1CD
			if(__NFUN_177__(JitterPercent, 1.0000000))
			{
				JitterPercent = 1.0000000;
				bJitterRestored = true;
			}
			Child = FirstChildWindow;
			J0x1D8:

			// End:0x29C [Loop If]
			if(__NFUN_119__(Child, none))
			{
				NewX = Child.SavedWinLeft;
				NewY = Child.SavedWinTop;
				// End:0x256
				if(__NFUN_176__(JitterPercent, 1.0000000))
				{
					__NFUN_184__(NewX, __NFUN_171__(__NFUN_171__(__NFUN_195__(), JitterMaxOffset), __NFUN_175__(1.0000000, JitterPercent)));
					__NFUN_184__(NewY, __NFUN_171__(__NFUN_171__(__NFUN_195__(), JitterMaxOffset), __NFUN_175__(1.0000000, JitterPercent)));
				}
				Child.WinLeft = NewX;
				Child.WinTop = NewY;
				Child = Child.NextSiblingWindow;
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x1D8;
			}
			bJittering = __NFUN_129__(bJitterRestored);
		}
	}
	super(UWindowWindow).BeforePaint(Canvas, X, Y);
	return;
}
