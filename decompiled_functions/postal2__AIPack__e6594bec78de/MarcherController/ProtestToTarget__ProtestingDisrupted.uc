Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MarcherController.ProtestToTarget.ProtestingDisrupted'
function ProtestingDisrupted()
{
	local @NULL NewAttacker;

	// End:0x0B
	if(bTriggeredAttack)
	{
		return;
	}
	// End:0x1C
	if(bKnowAttacker)
	{
		bTriggeredAttack = true;
	}
	// End:0x200
	if(__NFUN_114__(MyPawn.MyBodyFire, none))
	{
		// End:0x138
		if(__NFUN_130__(__NFUN_132__(__NFUN_119__(Attacker, none), bKnowAttacker), MyPawn.bHasViolentWeapon))
		{
			SetAttacker(NewAttacker);
			InterestPawn = NewAttacker;
			// End:0x92
			if(__NFUN_119__(Attacker, none))
			{
				DangerPos = Attacker.Location;				
			}
			else
			{
				DangerPos = MyPawn.Location;
			}
			MakeMoreAlert();
			SaveAttackerData();
			bPreserveMotionValues = true;
			// End:0x11F
			if(__NFUN_130__(bKnowAttacker, __NFUN_119__(Attacker, none)))
			{
				SwitchToBestWeapon();
				SetEndPoint(LastAttackerPos, MyPawn.AttackRange.Min);
				SetNextState('ShootAtAttacker', 'LookForAttacker');
				bStraightPath = UseStraightPath();
				GotoStateSave('RunToAttacker');				
			}
			else
			{
				SetNextState('RecognizeAttacker');
				GotoStateSave('ConfusedByDanger');
			}			
		}
		else
		{
			// End:0x16E
			if(__NFUN_130__(__NFUN_119__(P2Pawn(NewAttacker), none), __NFUN_129__(P2Pawn(NewAttacker).bAuthorityFigure)))
			{
				SetAttacker(NewAttacker);
			}
			InterestPawn = NewInterestPawn;
			// End:0x19B
			if(__NFUN_119__(InterestPawn, none))
			{
				DangerPos = InterestPawn.Location;				
			}
			else
			{
				DangerPos = MyPawn.Location;
			}
			GenSafeRangeMin();
			// End:0x1E2
			if(__NFUN_132__(MyPawn.bHasViolentWeapon, __NFUN_114__(Attacker, none)))
			{
				SetNextState('WatchForViolence');				
			}
			else
			{
				SetNextState('FleeFromAttacker');
			}
			bPreserveMotionValues = true;
			GotoStateSave('ConfusedByDanger');
		}
	}
	return;
}
