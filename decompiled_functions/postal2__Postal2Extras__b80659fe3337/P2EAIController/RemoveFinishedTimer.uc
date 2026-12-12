Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.RemoveFinishedTimer'
function RemoveFinishedTimer()
{
	local int idx;

	// End:0x20
	if(__NFUN_132__(__NFUN_154__(TimerList.Length, 0), __NFUN_153__(idx, TimerList.Length)))
	{
		return;
	}
	// End:0x47
	if(__NFUN_176__(TimerList[idx].ElapsedTime, TimerList[idx].FinishTime))
	{
		return;
	}
	TimerList.Remove(idx, 1);
	return;
}
