Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.StunRecover.Tick'
event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x18
	if(__NFUN_114__(MutantChamp, none))
	{
		return;
	}
	HealthRegenTime = __NFUN_244__(__NFUN_174__(HealthRegenTime, DeltaTime), StunRecoverTime);
	HealthRegenPct = __NFUN_172__(HealthRegenTime, StunRecoverTime);
	StunnedHealth = __NFUN_171__(MutantChamp.HealthMax, StunHealthPct);
	// End:0x9E
	if(bCureStunRecover)
	{
		MutantChamp.Health = int(__NFUN_174__(StunnedHealth, __NFUN_171__(__NFUN_175__(MutantChamp.HealthMax, StunnedHealth), HealthRegenPct)));		
	}
	else
	{
		MutantChamp.Health = int(__NFUN_174__(StunnedHealth, __NFUN_171__(__NFUN_175__(__NFUN_171__(MutantChamp.HealthMax, CureFailedHealthPct), StunnedHealth), HealthRegenPct)));
	}
	return;
}
