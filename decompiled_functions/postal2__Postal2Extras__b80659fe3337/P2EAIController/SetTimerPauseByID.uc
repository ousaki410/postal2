Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.SetTimerPauseByID'
function SetTimerPauseByID()
{
	local name ID;

	i = 0;
	J0x07:

	// End:0x53 [Loop If]
	if(__NFUN_150__(i, TimerList.Length))
	{
		// End:0x49
		if(__NFUN_254__(TimerList[i].TimerID, ID))
		{
			TimerList[i].bPause = bNewPause;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
