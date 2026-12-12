Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.AddKillJob'
function AddKillJob()
{
	local @NULL UseIcon;

	i = 0;
	J0x07:

	// End:0x9F [Loop If]
	if(__NFUN_150__(i, KillJobs.Length))
	{
		// End:0x95
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(KillJobs[i].BossPawn, none), __NFUN_254__(KillJobs[i].BossPawn.Tag, EnemyTag)), __NFUN_130__(__NFUN_119__(KillJobs[i].KillTrigger, none), __NFUN_254__(KillJobs[i].KillTrigger.Tag, TriggerTag))))
		{
			return -1;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x108
	if(__NFUN_255__(EnemyTag, 'None'))
	{
		// End:0xC7
		foreach __NFUN_313__(Class'FPSGame.FPSPawn', Boss, EnemyTag)
		{
			// End:0xC7
			break;			
		}		
		// End:0x105
		if(__NFUN_114__(Boss, none))
		{
			__NFUN_232__(__NFUN_168__("In AddKillJob, no boss with tag", string(EnemyTag)));
			return -1;
		}		
	}
	else
	{
		// End:0x1A2
		if(__NFUN_255__(TriggerTag, 'None'))
		{
			// End:0x144
			foreach __NFUN_313__(Class'Engine.Trigger', AWTrig, TriggerTag)
			{
				// End:0x143
				if(AWTrig.__NFUN_303__('AWTrigger'))
				{
					// End:0x144
					break;
				}				
			}			
			// End:0x19F
			if(__NFUN_132__(__NFUN_114__(AWTrig, none), __NFUN_129__(AWTrig.__NFUN_303__('AWTrigger'))))
			{
				__NFUN_232__(__NFUN_168__("In AddKillJob, no AWTrigger with tag", string(TriggerTag)));
				return -1;
			}			
		}
		else
		{
			__NFUN_232__("In AddKillJob, no boss or trigger tag specified");
			return -1;
		}
	}
	KillJobs.Insert(KillJobs.Length, 1);
	i = __NFUN_147__(KillJobs.Length, 1);
	KillJobs[i].StartTime = Level.TimeSeconds;
	KillJobs[i].HUDIcon = UseIcon;
	// End:0x24D
	if(__NFUN_119__(Boss, none))
	{
		KillJobs[i].BossPawn = Boss;
	}
	// End:0x26E
	if(__NFUN_119__(AWTrig, none))
	{
		KillJobs[i].KillTrigger = AWTrig;
	}
	KillJobs[i].bPercentageDisplay = bPercentageDisplay;
	KillJobs[i].bWillow = bWillow;
	KillJobs[i].WillowText = WillowText;
	return i;
	return;
}
