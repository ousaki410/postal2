Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWMover.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x59
	if(__NFUN_179__(float(Damage), DamageThreshold))
	{
		// End:0x2E
		if(bDamageTriggered)
		{
			self.Trigger(self, instigatedBy);			
		}
		else
		{
			// End:0x59
			if(bTriggerEventOnDamage)
			{
				// End:0x48
				if(bTriggerEventOnDamageOnce)
				{
					bTriggerEventOnDamage = false;
				}
				TriggerEvent(Event, self, Instigator);
			}
		}
	}
	return;
}
