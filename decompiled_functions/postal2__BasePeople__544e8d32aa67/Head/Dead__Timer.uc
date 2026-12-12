Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.Dead.Timer'
simulated function Timer()
{
	// End:0x85
	if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Client)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer))))
	{
		// End:0x79
		if(__NFUN_130__(__NFUN_129__(__NFUN_532__()), __NFUN_132__(__NFUN_132__(__NFUN_114__(MyBody, none), MyBody.bDeleteMe), __NFUN_152__(MyBody.Health, 0))))
		{
			__NFUN_279__();			
		}
		else
		{
			__NFUN_280__(2.0000000, false);
		}		
	}
	else
	{
		// End:0xFE
		if(__NFUN_176__(P2GameInfo(Level.Game).LimbsLifetimeMax, float(60)))
		{
			// End:0xF5
			if(__NFUN_130__(__NFUN_129__(__NFUN_532__()), __NFUN_132__(__NFUN_114__(MyBody, none), __NFUN_129__(MyBody.bHasHead))))
			{
				__NFUN_279__();
				// End:0xF2
				if(__NFUN_119__(MyBody, none))
				{
					MyBody.DestroyHeadBoltons();
				}				
			}
			else
			{
				__NFUN_280__(2.0000000, false);
			}
		}
	}
	return;
}
