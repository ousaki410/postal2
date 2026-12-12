Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.Dying.Timer'
function Timer()
{
	// End:0x4E
	if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Client)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer))))
	{
		// End:0x42
		if(__NFUN_129__(__NFUN_532__()))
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
		// End:0x82
		if(__NFUN_130__(__NFUN_129__(__NFUN_532__()), __NFUN_181__(P2GameInfo(Level.Game).BodiesLifetimeMax, float(0))))
		{
			__NFUN_279__();			
		}
		else
		{
			// End:0xB3
			if(__NFUN_130__(__NFUN_129__(__NFUN_532__()), P2GameInfo(Level.Game).CanRemoveThisBody(self)))
			{
				__NFUN_279__();				
			}
			else
			{
				__NFUN_280__(8.0000000, false);
			}
		}
	}
	return;
}
