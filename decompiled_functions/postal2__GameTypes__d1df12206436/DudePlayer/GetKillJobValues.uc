Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.GetKillJobValues'
function GetKillJobValues()
{
	local int Index;

	// End:0x39
	if(__NFUN_153__(Index, KillJobs.Length))
	{
		__NFUN_232__("In GetKillJobValues: invalid Index!");
		return;
	}
	// End:0xE1
	if(__NFUN_119__(KillJobs[Index].BossPawn, none))
	{
		usecount = KillJobs[Index].BossPawn.Health;
		UseMax = int(KillJobs[Index].BossPawn.HealthMax);
		// End:0xAD
		if(KillJobs[Index].bPercentageDisplay)
		{
			bPercentageDisplay = 1;			
		}
		else
		{
			bPercentageDisplay = 0;
		}
		// End:0xDE
		if(__NFUN_152__(usecount, 0))
		{
			FinishKillCount(KillJobs[Index].BossPawn.Tag);
		}		
	}
	else
	{
		// End:0x210
		if(__NFUN_119__(KillJobs[Index].KillTrigger, none))
		{
			AWTrig = AWTrigger(KillJobs[Index].KillTrigger);
			// End:0x13E
			if(__NFUN_114__(AWTrig, none))
			{
				__NFUN_232__("Invalid trigger in kill job");
				return;
			}
			UseMax = AWTrig.TimesTillTrigger;
			usecount = AWTrig.UseTimes;
			// End:0x1A2
			if(__NFUN_130__(__NFUN_154__(KillJobs[Index].OldCount, 0), __NFUN_154__(usecount, 0)))
			{
				KillJobs[Index].OldCount = usecount;				
			}
			else
			{
				// End:0x1E8
				if(__NFUN_155__(KillJobs[Index].OldCount, usecount))
				{
					KillJobs[Index].OldCount = usecount;
					KillJobs[Index].ShakeKillTime = 1.5000000;
				}
			}
			// End:0x206
			if(KillJobs[Index].bPercentageDisplay)
			{
				bPercentageDisplay = 1;				
			}
			else
			{
				bPercentageDisplay = 0;
			}			
		}
		else
		{
			__NFUN_232__("Boss pawn and Kill Trigger missing in kill count!");
			FinishKillCount(KillJobs[Index].BossPawn.Tag);
			return;
		}
	}
	return;
}
