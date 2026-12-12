Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterFeeder.StopStarter'
function StopStarter()
{
	local bool TriggerNext;

	// End:0x3B
	if(__NFUN_242__(AutoDestroy, false))
	{
		__NFUN_231__("stop starter feeder ");
		LifeSpan = 3.0000000;
		super.StopStarter(TriggerNext);
	}
	return;
}
