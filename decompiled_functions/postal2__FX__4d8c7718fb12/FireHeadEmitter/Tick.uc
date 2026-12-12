Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireHeadEmitter.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x2F
	if(__NFUN_132__(__NFUN_114__(myHead, none), myHead.bDeleteMe))
	{
		myHead = none;
		__NFUN_113__('WaitAfterFade');
		return;
	}
	__NFUN_267__(__NFUN_215__(myHead.Location, __NFUN_214__(myHead.Velocity, float(12))));
	super.Tick(DeltaTime);
	return;
}
