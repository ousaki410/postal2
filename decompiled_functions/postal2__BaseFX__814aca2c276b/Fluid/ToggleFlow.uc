Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Fluid.ToggleFlow'
function ToggleFlow()
{
	local float TimeToStop;

	bOldStopped = bStoppedFlow;
	bStoppedFlow = __NFUN_129__(bIsOn);
	// End:0x2D
	if(bStoppedFlow)
	{
		bStoppedOnce = true;
	}
	// End:0x65
	if(__NFUN_130__(__NFUN_119__(Next, none), __NFUN_243__(bOldStopped, bStoppedFlow)))
	{
		Next.ToggleFlow(TimeToStop, bIsOn);
	}
	return;
}
