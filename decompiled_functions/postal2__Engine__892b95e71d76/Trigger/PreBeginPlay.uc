Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Trigger.PreBeginPlay'
function PreBeginPlay()
{
	super(Actor).PreBeginPlay();
	// End:0x65
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(TriggerType), int(0)), __NFUN_154__(int(TriggerType), int(1))), __NFUN_154__(int(TriggerType), int(5))), __NFUN_130__(__NFUN_154__(int(TriggerType), int(2)), __NFUN_258__(ClassProximityType, Class'Engine.Pawn'))))
	{
		OnlyAffectPawns(true);
	}
	return;
}
