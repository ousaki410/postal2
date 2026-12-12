Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.checkpoint.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x231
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
		// End:0x1CC
		if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)))
		{
			// End:0x160
			if(__NFUN_119__(P2Player(Pawn(Other).Controller), none))
			{
				p2p = P2Player(Pawn(Other).Controller);
				// End:0x107
				if(__NFUN_154__(int(SaveSlot), int(0)))
				{
					P2GameInfoSingle(Level.Game).TryAutoSave(p2p, true);					
				}
				else
				{
					// End:0x13D
					if(__NFUN_154__(int(SaveSlot), int(1)))
					{
						P2GameInfoSingle(Level.Game).TryQuickSave(p2p, true);						
					}
					else
					{
						P2GameInfoSingle(Level.Game).TryCheckpointSave(p2p, true);
					}
				}
			}
			i = 0;
			J0x167:

			// End:0x1CC [Loop If]
			if(__NFUN_150__(i, 4))
			{
				// End:0x1C2
				if(__NFUN_114__(Pawn(Other).Controller.GoalList[i], self))
				{
					Pawn(Other).Controller.GoalList[i] = none;
					// [Explicit Break]
					goto J0x1CC;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x167;
			}
		}
		J0x1CC:

		// End:0x20B
		if(__NFUN_130__(__NFUN_123__(Message, ""), __NFUN_119__(Other.Instigator, none)))
		{
			Other.Instigator.ClientMessage(Message);
		}
		// End:0x21B
		if(bTriggerOnceOnly)
		{
			__NFUN_262__(false);			
		}
		else
		{
			// End:0x231
			if(__NFUN_177__(RepeatTriggerTime, float(0)))
			{
				__NFUN_280__(RepeatTriggerTime, false);
			}
		}
	}
	return;
}
