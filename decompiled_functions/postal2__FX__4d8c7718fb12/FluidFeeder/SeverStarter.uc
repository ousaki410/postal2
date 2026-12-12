Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.SeverStarter'
function SeverStarter()
{
	local float TimeToStop;

	// End:0x23
	if(__NFUN_119__(FStarter, none))
	{
		FStarter.bDestroyStarter = true;
		FStarter = none;
	}
	// End:0x4F
	if(__NFUN_119__(FFlowTrail, none))
	{
		FFlowTrail.ToggleFlow(TimeToStop, bIsOn);
		FFlowTrail = none;
	}
	bStarterInvalid = false;
	return;
}
