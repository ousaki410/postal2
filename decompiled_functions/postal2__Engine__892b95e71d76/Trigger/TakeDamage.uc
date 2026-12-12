Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Trigger.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0xC4
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bInitiallyActive, __NFUN_154__(int(TriggerType), int(4))), __NFUN_179__(float(Damage), DamageThreshold)), __NFUN_119__(instigatedBy, none)))
	{
		// End:0x7D
		if(__NFUN_177__(ReTriggerDelay, float(0)))
		{
			// End:0x69
			if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, TriggerTime), ReTriggerDelay))
			{
				return;
			}
			TriggerTime = Level.TimeSeconds;
		}
		TriggerEvent(Event, self, instigatedBy);
		// End:0xB7
		if(__NFUN_123__(Message, ""))
		{
			instigatedBy.Instigator.ClientMessage(Message);
		}
		// End:0xC4
		if(bTriggerOnceOnly)
		{
			__NFUN_262__(false);
		}
	}
	return;
}
