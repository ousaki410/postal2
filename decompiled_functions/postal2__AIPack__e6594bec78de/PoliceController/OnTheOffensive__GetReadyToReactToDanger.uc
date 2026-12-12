Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.OnTheOffensive.GetReadyToReactToDanger'
function GetReadyToReactToDanger()
{
	local Class dangerhere;

	// End:0xFA
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_114__(Attacker, CreatorPawn)), __NFUN_119__(AnimalPawn(CreatorPawn), none)))
	{
		// End:0xF8
		if(dangerhere.default.bCreatorIsAttacker)
		{
			// End:0xA1
			if(MyPawn.bHasViolentWeapon)
			{
				MyPawn.DropBoltons(MyPawn.Velocity);
				SetAttacker(CreatorPawn);
				MakeMoreAlert();
				SaveAttackerData(CreatorPawn);
				GotoStateSave('RecognizeAttacker');
				StateChange = 1;				
			}
			else
			{
				GenSafeRangeMin();
				InterestPawn = CreatorPawn;
				SetAttacker(InterestPawn);
				DangerPos = Attacker.Location;
				GotoStateSave('FleeFromAttacker');
				StateChange = 1;
			}
			LastAttackedTime = Level.TimeSeconds;
		}
		return;
	}
	// End:0x143
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), MyPawn.bPlayerIsFriend), CreatorPawn.bPlayer))
	{
		LastAttackedTime = Level.TimeSeconds;
		return;
	}
	// End:0x190
	if(__NFUN_130__(__NFUN_119__(P2Pawn(CreatorPawn), none), __NFUN_119__(PersonController(CreatorPawn.Controller), none)))
	{
		Attacked = PersonController(CreatorPawn.Controller).Attacker;
	}
	// End:0x2CC
	if(__NFUN_130__(__NFUN_181__(LastAttackedTime, Level.TimeSeconds), __NFUN_129__(__NFUN_258__(dangerhere, Class'MoreGame.AuthorityOrderMarker'))))
	{
		// End:0x25F
		if(__NFUN_132__(__NFUN_114__(CreatorPawn, Attacker), __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(Attacked, Attacker), __NFUN_119__(P2Pawn(CreatorPawn), none)), P2Pawn(CreatorPawn).bAuthorityFigure), __NFUN_114__(MyPawn.MyLeader, P2Pawn(CreatorPawn)))))
		{
			// End:0x25C
			if(dangerhere.default.bCreatorIsAttacker)
			{
				GoKilling();
				StateChange = 1;
				LastAttackedTime = Level.TimeSeconds;
				return;
			}			
		}
		else
		{
			// End:0x2CC
			if(__NFUN_130__(__NFUN_132__(__NFUN_114__(P2Pawn(CreatorPawn), none), __NFUN_129__(P2Pawn(CreatorPawn).bAuthorityFigure)), __NFUN_114__(Attacked, Attacker)))
			{
				// End:0x2B7
				if(FriendWithMe(CreatorPawn))
				{
					GotoStateSave('ShootAtAttacker');					
				}
				else
				{
					HandleNewThreat(CreatorPawn);
				}
				StateChange = 1;
				return;
			}
		}
	}
	LastAttackedTime = Level.TimeSeconds;
	return;
	return;
}
