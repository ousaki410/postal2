Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.FiringDown.Timer'
function Timer()
{
	FireWeapons();
	// End:0x19
	if(IsPlayerDead())
	{
		__NFUN_113__('MoveToPlayer');		
	}
	else
	{
		// End:0x2C
		if(ShouldThrowGrenade())
		{
			__NFUN_113__('ThrowGrenade');			
		}
		else
		{
			// End:0x45
			if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
			{
				__NFUN_113__('Reloading');				
			}
			else
			{
				// End:0x86
				if(bJumpDown)
				{
					// End:0x61
					if(ShouldMoveToCover())
					{
						__NFUN_113__('MoveToCoverWhileFiring');						
					}
					else
					{
						// End:0x7F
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
			}
		}
	}
	return;
}
