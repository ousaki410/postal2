Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBox.AfterPaint'
function AfterPaint()
{
	local @NULL C;

	super(UWindowWindow).AfterPaint(C, X, Y);
	// End:0x58
	if(__NFUN_155__(TimeOut, 0))
	{
		__NFUN_165__(FrameCount);
		// End:0x58
		if(__NFUN_153__(FrameCount, 5))
		{
			TimeOutTime = __NFUN_174__(GetEntryLevel().TimeSeconds, float(TimeOut));
			TimeOut = 0;
		}
	}
	// End:0xC0
	if(__NFUN_181__(TimeOutTime, float(0)))
	{
		// End:0x94
		if(__NFUN_177__(GetEntryLevel().TimeSeconds, TimeOutTime))
		{
			TimeOutTime = 0.0000000;
			bTimedOut = true;			
		}
		else
		{
			// End:0xC0
			if(__NFUN_119__(TimerButton, none))
			{
				SetTimerButtonText(__NFUN_146__(int(__NFUN_175__(TimeOutTime, GetEntryLevel().TimeSeconds)), 1));
			}
		}
	}
	return;
}
