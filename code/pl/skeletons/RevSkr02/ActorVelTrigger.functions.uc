// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr02.u

// obj decompile RevSkr02.ActorVelTrigger.Touch

function Touch()
{
	local @NULL Other;

	// End:0x1F3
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
		TriggerEvent(Event, Other, Other.Instigator);
		// End:0xF7
		if(__NFUN_119__(Other, none))
		{
			// End:0xD5
			if(DestroyInstigator)
			{
				// End:0xC6
				if(__NFUN_119__(FactoryGarbage(Other).AttachmentH, none))
				{
					FactoryGarbage(Other).AttachmentH.__NFUN_279__();
				}
				Other.__NFUN_279__();				
			}
			else
			{
				Other.__NFUN_3970__(6);
				Other.Velocity = NewVelocity;
			}
		}
		// End:0x18E
		if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)))
		{
			i = 0;
			J0x129:

			// End:0x18E [Loop If]
			if(__NFUN_150__(i, 4))
			{
				// End:0x184
				if(__NFUN_114__(Pawn(Other).Controller.GoalList[i], self))
				{
					Pawn(Other).Controller.GoalList[i] = none;
					// [Explicit Break]
					goto J0x18E;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x129;
			}
		}
		J0x18E:

		// End:0x1CD
		if(__NFUN_130__(__NFUN_123__(Message, ""), __NFUN_119__(Other.Instigator, none)))
		{
			Other.Instigator.ClientMessage(Message);
		}
		// End:0x1DD
		if(bTriggerOnceOnly)
		{
			__NFUN_262__(false);			
		}
		else
		{
			// End:0x1F3
			if(__NFUN_177__(RepeatTriggerTime, float(0)))
			{
				__NFUN_280__(RepeatTriggerTime, false);
			}
		}
	}
	return;
}
