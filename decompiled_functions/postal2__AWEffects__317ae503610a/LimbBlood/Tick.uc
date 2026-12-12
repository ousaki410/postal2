Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.LimbBlood.Tick'
event Tick()
{
	local float Delta;

	super(Actor).Tick(Delta);
	// End:0x2C
	if(__NFUN_132__(__NFUN_114__(Base, none), __NFUN_114__(Owner, none)))
	{
		SelfDestroy();
		__NFUN_279__();
	}
	return;
}
