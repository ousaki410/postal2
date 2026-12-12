Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.MoveToDude.Timer'
function Timer()
{
	// End:0x20
	if(__NFUN_130__(__NFUN_129__(IsPostalDudeValid()), HasReachedPostalDude()))
	{
		__NFUN_113__('TauntDeadDude');		
	}
	else
	{
		// End:0x33
		if(ShouldUseBansheeScream())
		{
			__NFUN_113__('BansheeScream');			
		}
		else
		{
			// End:0x58
			if(ShouldUseDashSlashAttack())
			{
				// End:0x4E
				if(CanLeapBack())
				{
					SetupLeapAwayFromDude();					
				}
				else
				{
					__NFUN_113__('DashSlashPrep');
				}				
			}
			else
			{
				// End:0x89
				if(__NFUN_130__(IsCloseEnoughToAttack(), IsFacingPostalDude()))
				{
					// End:0x7F
					if(CanUseFinisher())
					{
						__NFUN_113__('FinisherSlash');						
					}
					else
					{
						__NFUN_113__('SlashPlayer');
					}					
				}
				else
				{
					// End:0x9B
					if(ShouldLeapOntoLedge())
					{
						SetupLeapToLedge();						
					}
					else
					{
						// End:0xAA
						if(ShouldLeapTowardsDude())
						{
							SetupLeapToDude();
						}
					}
				}
			}
		}
	}
	return;
}
