Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.CheckForCellIdle'
function CheckForCellIdle()
{
	// End:0xD5
	if(FreeToSeekPlayer())
	{
		// End:0x61
		if(__NFUN_130__(__NFUN_130__(P2MoCapPawn(Pawn).bCellUser, __NFUN_178__(__NFUN_195__(), P2MoCapPawn(Pawn).IdleCellPct)), __NFUN_129__(P2MoCapPawn(Pawn).bIsFat)))
		{
			__NFUN_113__('PerformCellIdle');			
		}
		else
		{
			// End:0x85
			if(__NFUN_178__(__NFUN_195__(), P2MoCapPawn(Pawn).IdleFartPct))
			{
				__NFUN_113__('Farting');				
			}
			else
			{
				// End:0xD5
				if(__NFUN_178__(__NFUN_195__(), P2MoCapPawn(Pawn).IdleSneezePct))
				{
					// End:0xCE
					if(__NFUN_130__(__NFUN_281__('WalkToTarget'), __NFUN_176__(__NFUN_195__(), 0.5000000)))
					{
						bPreserveMotionValues = true;
						GotoStateSave('SneezingWalking');						
					}
					else
					{
						__NFUN_113__('Sneezing');
					}
				}
			}
		}
	}
	return;
}
