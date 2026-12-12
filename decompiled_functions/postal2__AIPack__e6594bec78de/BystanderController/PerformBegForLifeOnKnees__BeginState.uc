Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.PerformBegForLifeOnKnees.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	MyPawn.SetMood(1, 1.0000000);
	Focus = Attacker;
	__NFUN_139__(BeggedCount);
	StateCount = 0;
	// End:0x67
	if(__NFUN_178__(__NFUN_195__(), MyPawn.Cajones))
	{
		UseAttribute = 2.0000000;		
	}
	else
	{
		// End:0x9C
		if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), MyPawn.Rebel), __NFUN_119__(P2Pawn(Attacker), none)))
		{
			UseAttribute = 4.0000000;			
		}
		else
		{
			// End:0xD6
			if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), MyPawn.Rebel), __NFUN_178__(__NFUN_195__(), MyPawn.Cajones)))
			{
				UseAttribute = 3.0000000;				
			}
			else
			{
				UseAttribute = 1.0000000;
			}
		}
	}
	return;
}
