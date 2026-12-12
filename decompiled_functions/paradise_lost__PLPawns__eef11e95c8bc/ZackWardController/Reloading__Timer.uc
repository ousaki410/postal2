Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.Reloading.Timer'
function Timer()
{
	CurrentBurstCount = 0;
	MaxBurstCount = int(RandRange(BurstCount.Min, BurstCount.Max));
	// End:0x51
	if(__NFUN_129__(bJumpDown))
	{
		// End:0x47
		if(ShouldThrowGrenade())
		{
			__NFUN_113__('ThrowGrenade');			
		}
		else
		{
			__NFUN_113__('FiringDown');
		}		
	}
	else
	{
		// End:0x64
		if(IsPlayerDead())
		{
			__NFUN_113__('MoveToPlayer');			
		}
		else
		{
			// End:0x82
			if(__NFUN_130__(InFiringRangeOfPlayer(), HasLineOfSightToPlayer()))
			{
				__NFUN_113__('StandWhileFiring');				
			}
			else
			{
				__NFUN_113__('MoveToPlayerWhileFiring');
			}
		}
	}
	return;
}
