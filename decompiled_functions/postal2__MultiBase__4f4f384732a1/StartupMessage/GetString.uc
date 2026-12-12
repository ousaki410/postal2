Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.StartupMessage.GetString'
static function GetString()
{
	local @NULL P;

	// End:0x44
	if(__NFUN_130__(__NFUN_119__(RelatedPRI_1, none), __NFUN_154__(int(RelatedPRI_1.Level.NetMode), int(NM_Standalone))))
	{
		// End:0x41
		if(__NFUN_150__(Switch, 2))
		{
			return default.SinglePlayer;
		}		
	}
	else
	{
		// End:0x9E
		if(__NFUN_154__(Switch, 1))
		{
			// End:0x7B
			if(__NFUN_132__(__NFUN_114__(RelatedPRI_1, none), __NFUN_129__(RelatedPRI_1.bWaitingPlayer)))
			{
				return default.Stage[0];				
			}
			else
			{
				// End:0x98
				if(RelatedPRI_1.bReadyToPlay)
				{
					return default.Stage[1];					
				}
				else
				{
					return default.NotReady;
				}
			}
		}
	}
	return default.Stage[Switch];
	return;
}
