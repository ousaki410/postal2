Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.UpdateTimerList'
function UpdateTimerList()
{
	local float DeltaTime;

	i = 0;
	J0x07:

	// End:0x5F [Loop If]
	if(__NFUN_150__(i, TimerList.Length))
	{
		// End:0x55
		if(__NFUN_129__(TimerList[i].bPause))
		{
			TimerList[i].ElapsedTime = __NFUN_174__(TimerList[i].ElapsedTime, DeltaTime);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	i = 0;
	J0x66:

	// End:0x146 [Loop If]
	if(__NFUN_150__(i, TimerList.Length))
	{
		// End:0x13C
		if(__NFUN_179__(TimerList[i].ElapsedTime, TimerList[i].FinishTime))
		{
			TimerFinished(TimerList[i].TimerID);
			TimerList[i].LoopCount = __NFUN_250__(-1, __NFUN_147__(TimerList[i].LoopCount, 1));
			// End:0x11A
			if(__NFUN_132__(__NFUN_129__(TimerList[i].bLoops), __NFUN_154__(TimerList[i].LoopCount, 0)))
			{
				RemoveFinishedTimer(i);
				return;
				// [Explicit Continue]
				goto J0x13C;
			}
			__NFUN_185__(TimerList[i].ElapsedTime, TimerList[i].FinishTime);
		}
		J0x13C:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x66;
	}
	return;
}
