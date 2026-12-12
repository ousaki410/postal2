Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MatchIntro.Update'
function Update()
{
	local @NULL Canvas;

	CurrentTime = Level.TimeSeconds;
	// End:0x18C
	if(bRunning)
	{
		// End:0xAB
		if(__NFUN_129__(bStableFrameRate))
		{
			// End:0x47
			if(__NFUN_180__(FirstFrameTime, float(-1)))
			{
				FirstFrameTime = CurrentTime;				
			}
			else
			{
				// End:0x67
				if(__NFUN_178__(__NFUN_175__(CurrentTime, LastFrameTime), MaxGoodFrameTime))
				{
					__NFUN_165__(ConsecGoodFrames);					
				}
				else
				{
					ConsecGoodFrames = 0;
				}
			}
			LastFrameTime = CurrentTime;
			// End:0xA8
			if(__NFUN_132__(__NFUN_154__(ConsecGoodFrames, MinGoodFrames), __NFUN_177__(__NFUN_175__(CurrentTime, FirstFrameTime), MaxStableWaitTime)))
			{
				bStableFrameRate = true;
			}			
		}
		else
		{
			// End:0x16E
			if(__NFUN_132__(__NFUN_177__(Percent, 0.0000000), IsReadyForRun()))
			{
				// End:0xDF
				if(__NFUN_180__(Percent, 0.0000000))
				{
					StartTime = CurrentTime;
				}
				// End:0xF6
				if(bJumpToEnd)
				{
					Percent = 1.0000000;					
				}
				else
				{
					Percent = __NFUN_172__(__NFUN_175__(CurrentTime, StartTime), TotalDuration);
				}
				// End:0x129
				if(__NFUN_180__(Percent, 0.0000000))
				{
					Percent = 0.0001000;
				}
				// End:0x143
				if(__NFUN_177__(Percent, 1.0000000))
				{
					Percent = 1.0000000;
				}
				ElapsedTime = __NFUN_171__(Percent, TotalDuration);
				Run(Canvas);
				PrevPercent = Percent;				
			}
			else
			{
				// End:0x18C
				if(__NFUN_177__(__NFUN_175__(CurrentTime, RealStartTime), MaxReadyWaitTime))
				{
					bRunning = false;
				}
			}
		}
	}
	return;
}
