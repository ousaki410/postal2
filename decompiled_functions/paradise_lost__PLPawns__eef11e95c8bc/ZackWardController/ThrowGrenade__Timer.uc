Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.ThrowGrenade.Timer'
function Timer()
{
	// End:0x15
	if(__NFUN_129__(bJumpDown))
	{
		__NFUN_113__('FiringDown');		
	}
	else
	{
		// End:0x2E
		if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
		{
			__NFUN_113__('Reloading');			
		}
		else
		{
			// End:0x4C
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
