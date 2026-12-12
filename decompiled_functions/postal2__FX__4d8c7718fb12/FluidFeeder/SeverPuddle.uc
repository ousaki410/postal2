Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.SeverPuddle'
function SeverPuddle()
{
	local @NULL CheckP;

	// End:0x25
	if(__NFUN_119__(CheckP, none))
	{
		CheckP.ToggleFlow(TimeToStop, bIsOn);
	}
	bKeep = false;
	// End:0x55
	if(__NFUN_119__(CheckP, none))
	{
		bKeep = CheckP.CheckToKeep();
		CheckP = none;
	}
	return bKeep;
	return;
}
