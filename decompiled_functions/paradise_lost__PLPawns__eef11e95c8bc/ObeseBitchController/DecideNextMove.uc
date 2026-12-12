Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.DecideNextMove'
function DecideNextMove()
{
	// End:0x72
	if(IsPostalDudeValid())
	{
		// End:0x1C
		if(ShouldUseBansheeScream())
		{
			__NFUN_113__('BansheeScream');			
		}
		else
		{
			// End:0x2F
			if(ShouldUseShockwaveAttack())
			{
				__NFUN_113__('Shockwave');				
			}
			else
			{
				// End:0x42
				if(ShouldUseRockDropAttack())
				{
					__NFUN_113__('RockDrop');					
				}
				else
				{
					// End:0x55
					if(IsCloseEnoughForStomp())
					{
						__NFUN_113__('ButtStomp');						
					}
					else
					{
						// End:0x68
						if(ShouldUseDashAttack())
						{
							__NFUN_113__('DashAttackPrep');							
						}
						else
						{
							__NFUN_113__('MoveToDude');
						}
					}
				}
			}
		}		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}
