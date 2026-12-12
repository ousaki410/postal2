Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.AddTimer'
function AddTimer()
{
	local float Duration;

	// End:0x20
	if(IsExistingTimer(ID))
	{
		ResetTimer(ID, Duration);
		return;
	}
	NewTimer.bPause = false;
	NewTimer.bLoops = bLoops;
	NewTimer.LoopCount = __NFUN_250__(-1, LoopCnt);
	NewTimer.FinishTime = __NFUN_245__(0.0100000, Duration);
	NewTimer.TimerID = ID;
	TimerList.Insert(TimerList.Length, 1);
	TimerList[__NFUN_147__(TimerList.Length, 1)] = NewTimer;
	return;
}
