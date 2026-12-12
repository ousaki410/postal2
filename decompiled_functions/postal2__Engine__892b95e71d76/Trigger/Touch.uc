Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Trigger.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x177
	if(IsRelevant(Other))
	{
		// End:0x61
		if(__NFUN_177__(ReTriggerDelay, float(0)))
		{
			// End:0x4D
			if(__NFUN_130__(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, TriggerTime), ReTriggerDelay), __NFUN_181__(TriggerTime, 0.0000000)))
			{
				return;
			}
			TriggerTime = Level.TimeSeconds;
		}
		TriggerEvent(Event, self, Other.Instigator);
		// End:0x112
		if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)))
		{
			i = 0;
			J0xAD:

			// End:0x112 [Loop If]
			if(__NFUN_150__(i, 4))
			{
				// End:0x108
				if(__NFUN_114__(Pawn(Other).Controller.GoalList[i], self))
				{
					Pawn(Other).Controller.GoalList[i] = none;
					// [Explicit Break]
					goto J0x112;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xAD;
			}
		}
		J0x112:

		// End:0x151
		if(__NFUN_130__(__NFUN_123__(Message, ""), __NFUN_119__(Other.Instigator, none)))
		{
			Other.Instigator.ClientMessage(Message);
		}
		// End:0x161
		if(bTriggerOnceOnly)
		{
			__NFUN_262__(false);			
		}
		else
		{
			// End:0x177
			if(__NFUN_177__(RepeatTriggerTime, float(0)))
			{
				__NFUN_280__(RepeatTriggerTime, false);
			}
		}
	}
	return;
}
