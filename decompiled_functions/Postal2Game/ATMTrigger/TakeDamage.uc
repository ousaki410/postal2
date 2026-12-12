Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ATMTrigger.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x148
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
		bTriggered = true;
		// End:0x148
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
