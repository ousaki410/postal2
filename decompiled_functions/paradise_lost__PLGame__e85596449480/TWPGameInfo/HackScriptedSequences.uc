Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.HackScriptedSequences'
function HackScriptedSequences()
{
	local int i;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(self), "HackScriptedSequences("), string(IsSecondWeek())), "), bSequencesHackDone="), string(bSequencesHackDone)));
	// End:0x65
	if(__NFUN_132__(__NFUN_129__(IsSecondWeek()), bSequencesHackDone))
	{
		return;
	}
	WeekDays = 7;
	__NFUN_231__(__NFUN_168__(string(self), "Hacking Scripted Triggers..."));
	// End:0x1FF
	foreach __NFUN_304__(Class'FPSGame.ScriptedTrigger', aScriptedTrigger)
	{
		// End:0x1FE
		if(__NFUN_119__(aScriptedTrigger, none))
		{
			i = 0;
			J0xB4:

			// End:0x1FE [Loop If]
			if(__NFUN_150__(i, aScriptedTrigger.Actions.Length))
			{
				// End:0x1F4
				if(__NFUN_130__(__NFUN_119__(ACTION_IfGameState(aScriptedTrigger.Actions[i]), none), __NFUN_154__(int(ACTION_IfGameState(aScriptedTrigger.Actions[i]).test), 3)))
				{
					OldDayNumber = ACTION_IfGameState(aScriptedTrigger.Actions[i]).Number;
					// End:0x1CB
					if(__NFUN_152__(OldDayNumber, 7))
					{
						NewDayNumber = __NFUN_146__(OldDayNumber, WeekDays);
						ACTION_IfGameState(aScriptedTrigger.Actions[i]).Number = NewDayNumber;
						__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedTrigger), "Hacked day number check from"), string(OldDayNumber)), "to"), string(NewDayNumber)));
						// [Explicit Continue]
						goto J0x1F4;
					}
					__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedTrigger), "day number is"), string(OldDayNumber)), "!?"));
				}
				J0x1F4:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xB4;
			}
		}		
	}	
	__NFUN_231__(__NFUN_168__(string(self), "Hacking Scripted Sequences..."));
	// End:0x3A5
	foreach __NFUN_304__(Class'FPSGame.ScriptedSequence', aScriptedSequence)
	{
		// End:0x3A4
		if(__NFUN_130__(__NFUN_119__(aScriptedSequence, none), __NFUN_114__(ScriptedTrigger(aScriptedSequence), none)))
		{
			i = 0;
			J0x25A:

			// End:0x3A4 [Loop If]
			if(__NFUN_150__(i, aScriptedSequence.Actions.Length))
			{
				// End:0x39A
				if(__NFUN_130__(__NFUN_119__(ACTION_IfGameState(aScriptedSequence.Actions[i]), none), __NFUN_154__(int(ACTION_IfGameState(aScriptedSequence.Actions[i]).test), 3)))
				{
					OldDayNumber = ACTION_IfGameState(aScriptedSequence.Actions[i]).Number;
					// End:0x371
					if(__NFUN_152__(OldDayNumber, 7))
					{
						NewDayNumber = __NFUN_146__(OldDayNumber, WeekDays);
						ACTION_IfGameState(aScriptedSequence.Actions[i]).Number = NewDayNumber;
						__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedSequence), "Hacked day number check from"), string(OldDayNumber)), "to"), string(NewDayNumber)));
						// [Explicit Continue]
						goto J0x39A;
					}
					__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(aScriptedSequence), "day number is"), string(OldDayNumber)), "!?"));
				}
				J0x39A:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x25A;
			}
		}		
	}	
	bSequencesHackDone = true;
	return;
}
