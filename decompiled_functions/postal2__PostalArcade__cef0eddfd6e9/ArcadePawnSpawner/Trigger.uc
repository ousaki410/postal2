Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ArcadePawnSpawner.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x67
	if(bSetActiveAfterTrigger)
	{
		bSetActiveAfterTrigger = false;
		bActive = true;
		// End:0x33
		if(__NFUN_130__(bMonitorWorld, bActive))
		{
			InitMonitor();
		}
		// End:0x62
		if(__NFUN_129__(bDeleteMe))
		{
			// End:0x59
			if(__NFUN_177__(PostTriggerStartTime, 0.0000000))
			{
				__NFUN_280__(PostTriggerStartTime, false);				
			}
			else
			{
				DoSpawn();
			}			
		}
		else
		{
			return;
		}		
	}
	else
	{
		__NFUN_113__('None');
		// End:0x8F
		if(__NFUN_258__(Other.Class, GetSpawnClass()))
		{
			__NFUN_166__(TotalAlive);
		}
		// End:0xA9
		if(__NFUN_181__(SpawnRate, float(0)))
		{
			__NFUN_280__(GetRate(), false);			
		}
		else
		{
			DoSpawn();
		}
	}
	return;
}
