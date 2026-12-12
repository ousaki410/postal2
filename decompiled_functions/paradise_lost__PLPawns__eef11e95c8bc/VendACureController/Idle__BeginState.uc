Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.Idle.BeginState'
function BeginState()
{
	LogDebug("Entered Idle state...");
	Enemy = none;
	InterestPawn = none;
	VendACure.SetMood(0, 1.0000000);
	FaceForward();
	__NFUN_280__(IdleThinkInterval, true);
	AddTimer(IdleWaitTime, 'IdleWaitFinished', false);
	AddTimer(GetRangeValue(IdleDialogIntervals), 'PlayIdleSound', false);
	return;
}
