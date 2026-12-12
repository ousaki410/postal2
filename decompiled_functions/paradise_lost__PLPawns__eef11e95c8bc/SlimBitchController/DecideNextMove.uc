Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.DecideNextMove'
function DecideNextMove()
{
	// End:0x10
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');
	}
	// End:0x25
	if(__NFUN_129__(bPrebattleWait))
	{
		__NFUN_113__('PrebattleWait');		
	}
	else
	{
		// End:0x4A
		if(ShouldUseDashSlashAttack())
		{
			// End:0x40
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
			// End:0x7B
			if(__NFUN_130__(IsCloseEnoughToAttack(), IsFacingPostalDude()))
			{
				// End:0x71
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
				__NFUN_113__('MoveToDude');
			}
		}
	}
	return;
}
