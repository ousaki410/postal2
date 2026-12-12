Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameReplicationInfo.Timer'
simulated function Timer()
{
	local int i;

	// End:0x9C
	if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
	{
		// End:0x99
		if(__NFUN_179__(__NFUN_175__(Level.TimeSeconds, SecondCount), Level.TimeDilation))
		{
			__NFUN_165__(ElapsedTime);
			// End:0x65
			if(__NFUN_155__(RemainingMinute, 0))
			{
				RemainingTime = RemainingMinute;
				RemainingMinute = 0;
			}
			// End:0x84
			if(__NFUN_130__(__NFUN_151__(RemainingTime, 0), __NFUN_129__(bStopCountDown)))
			{
				__NFUN_166__(RemainingTime);
			}
			__NFUN_184__(SecondCount, Level.TimeDilation);
		}		
	}
	else
	{
		// End:0x159
		if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
		{
			OldHolder[0] = FlagHolder[0];
			OldHolder[1] = FlagHolder[1];
			i = 0;
			J0xDA:

			// End:0x159 [Loop If]
			if(__NFUN_150__(i, PRIArray.Length))
			{
				// End:0x14F
				if(__NFUN_130__(__NFUN_119__(PRIArray[i].HasFlag, none), __NFUN_119__(PRIArray[i].Team, none)))
				{
					FlagHolder[PRIArray[i].Team.TeamIndex] = PRIArray[i];
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xDA;
			}
		}
	}
	return;
}
