Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.LeapLand.Timer'
function Timer()
{
	// End:0x13
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');		
	}
	else
	{
		// End:0x26
		if(ShouldUseDashSlashAttack())
		{
			__NFUN_113__('DashSlashPrep');			
		}
		else
		{
			// End:0x57
			if(__NFUN_130__(IsCloseEnoughToAttack(), IsFacingPostalDude()))
			{
				// End:0x4D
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
