Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.ReactToAttack.DetermineAttitudeToAttacker'
function DetermineAttitudeToAttacker()
{
	SaveAttackerData();
	// End:0x7A
	if(__NFUN_176__(float(MyPawn.Health), __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.PainThreshold), MyPawn.HealthMax)))
	{
		// End:0x6A
		if(__NFUN_177__(MyPawn.Beg, __NFUN_195__()))
		{
			StartBegging(P2Pawn(Attacker));
			return;			
		}
		else
		{
			GotoStateSave('FleeFromDanger');
			return;
		}		
	}
	else
	{
		GotoStateSave('RecognizeAttacker');
		return;
	}
	return;
}
