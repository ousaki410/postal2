Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.RemoveTimerByID'
function RemoveTimerByID()
{
	local name ID;

	// End:0x0E
	if(__NFUN_154__(TimerList.Length, 0))
	{
		return;
	}
	i = 0;
	J0x15:

	// End:0x55 [Loop If]
	if(__NFUN_150__(i, TimerList.Length))
	{
		// End:0x4B
		if(__NFUN_254__(TimerList[i].TimerID, ID))
		{
			TimerList.Remove(i, 1);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x15;
	}
	return;
}
