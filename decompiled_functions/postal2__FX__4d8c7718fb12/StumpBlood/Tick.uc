Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.StumpBlood.Tick'
event Tick()
{
	local float Delta;

	super(Actor).Tick(Delta);
	// End:0x5E
	if(__NFUN_130__(__NFUN_129__(AutoDestroy), __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(Base, none), __NFUN_114__(Owner, none)), Base.bDeleteMe), Owner.bDeleteMe)))
	{
		SelfDestroy();
	}
	return;
}
