Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.MoveToDestination.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered MoveToDestination: ", string(DestinationNode)), " state..."));
	Enemy = none;
	InterestPawn = none;
	VendACure.SetPawnWalking(true);
	__NFUN_280__(MoveThinkInterval, true);
	AddTimer(GetRangeValue(IdleDialogIntervals), 'PlayIdleSound', false);
	return;
}
