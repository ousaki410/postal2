Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.CrackolaTrigger.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x18C
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bInitiallyActive, __NFUN_154__(int(TriggerType), int(4))), __NFUN_179__(float(Damage), DamageThreshold)), __NFUN_119__(instigatedBy, none)))
	{
		// End:0x68
		if(__NFUN_130__(__NFUN_119__(CrackolaUseTrigger(MyUseTrigger), none), __NFUN_152__(CrackolaUseTrigger(MyUseTrigger).QuantityAvailable, 0)))
		{
			return;
		}
		// End:0xAA
		if(__NFUN_177__(ReTriggerDelay, float(0)))
		{
			// End:0x96
			if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, TriggerTime), ReTriggerDelay))
			{
				return;
			}
			TriggerTime = Level.TimeSeconds;
		}
		TriggerEvent(Event, self, instigatedBy);
		// End:0xE4
		if(__NFUN_123__(Message, ""))
		{
			instigatedBy.Instigator.ClientMessage(Message);
		}
		// End:0xF1
		if(bTriggerOnceOnly)
		{
			__NFUN_262__(false);
		}
		// End:0x108
		if(__NFUN_119__(MyUseTrigger, none))
		{
			MyUseTrigger.__NFUN_279__();
		}
		bTriggered = true;
		// End:0x18C
		if(__NFUN_130__(__NFUN_119__(DangerMarker, none), __NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.CuttingDamage'), __NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))))
		{
			ADanger = __NFUN_278__(DangerMarker,,, HitLocation);
			ADanger.CreatorPawn = FPSPawn(instigatedBy);
			ADanger.OriginActor = self;
			ADanger.NotifyAndDie();
		}
	}
	return;
}
