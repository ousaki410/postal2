Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2TriggerVolume.PawnEnteredVolume'
simulated function PawnEnteredVolume()
{
	local @NULL Other;

	// End:0x152
	if(IsRelevant(Other))
	{
		// End:0x50
		if(__NFUN_177__(ReTriggerDelay, float(0)))
		{
			// End:0x3C
			if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, TriggerTime), ReTriggerDelay))
			{
				return;
			}
			TriggerTime = Level.TimeSeconds;
		}
		TriggerEvent(Event, self, Other.Instigator);
		// End:0xED
		if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(Other.Controller, none)))
		{
			i = 0;
			J0x92:

			// End:0xED [Loop If]
			if(__NFUN_150__(i, 4))
			{
				// End:0xE3
				if(__NFUN_114__(Other.Controller.GoalList[i], self))
				{
					Other.Controller.GoalList[i] = none;
					// [Explicit Break]
					goto J0xED;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x92;
			}
		}
		J0xED:

		// End:0x12C
		if(__NFUN_130__(__NFUN_123__(Message, ""), __NFUN_119__(Other.Instigator, none)))
		{
			Other.Instigator.ClientMessage(Message);
		}
		// End:0x13C
		if(bTriggerOnceOnly)
		{
			__NFUN_262__(false);			
		}
		else
		{
			// End:0x152
			if(__NFUN_177__(RepeatTriggerTime, float(0)))
			{
				__NFUN_280__(RepeatTriggerTime, false);
			}
		}
	}
	return;
}
