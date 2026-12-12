Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedSequence.SetActions'
function SetActions()
{
	local @NULL C;

	// End:0x31
	if(__NFUN_119__(C.CurrentAnimation, none))
	{
		C.CurrentAnimation.SetCurrentAnimationFor(C);
	}
	J0x31:

	// End:0x345 [Loop If]
	if(__NFUN_129__(bDone))
	{
		// End:0xF8
		if(__NFUN_150__(C.ActionNum, Actions.Length))
		{
			// End:0x94
			if(ValidAction(C.ActionNum))
			{
				NewScript = Actions[C.ActionNum].GetScript(self);				
			}
			else
			{
				NewScript = none;
				__NFUN_232__(__NFUN_112__(__NFUN_168__(__NFUN_112__(__NFUN_112__(GetItemName(string(self)), " action "), string(C.ActionNum)), Actions[C.ActionNum].GetActionString()), " NOT VALID!!!"));
			}			
		}
		else
		{
			NewScript = none;
		}
		// End:0x14B
		if(__NFUN_114__(NewScript, none))
		{
			// End:0x139
			if(bLoggingEnabled)
			{
				__NFUN_231__(__NFUN_112__(GetLogPrefix(C), "reached end of script"));
			}
			C.CurrentAction = none;
			return;
		}
		// End:0x1A6
		if(__NFUN_119__(NewScript, self))
		{
			// End:0x190
			if(bLoggingEnabled)
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(GetLogPrefix(C), "switched to new script "), string(NewScript)));
			}
			C.SetNewScript(NewScript);
			return;
		}
		// End:0x1FF
		if(__NFUN_114__(Actions[C.ActionNum], none))
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " no action "), string(C.ActionNum)), "!!!"));
			C.CurrentAction = none;
			return;
		}
		// End:0x258
		if(bLoggingEnabled)
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(GetLogPrefix(C), "action["), string(C.ActionNum)), "]="), Actions[C.ActionNum].GetActionString()));
		}
		bDone = Actions[C.ActionNum].InitActionFor(C);
		// End:0x2B7
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(C, none), C.bDeleteMe), C.bPendingDestroy))
		{
			return;
		}
		// End:0x342
		if(__NFUN_129__(bDone))
		{
			// End:0x31F
			if(__NFUN_114__(Actions[C.ActionNum], none))
			{
				__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " has no action "), string(C.ActionNum)), "!!!"));
				C.CurrentAction = none;
				return;
			}
			Actions[C.ActionNum].ProceedToNextAction(C);
		}
		// [Loop Continue]
		goto J0x31;
	}
	return;
}
