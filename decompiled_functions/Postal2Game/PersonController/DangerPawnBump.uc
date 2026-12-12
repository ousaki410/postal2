Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DangerPawnBump'
function DangerPawnBump()
{
	local @NULL Other;

	// End:0x12
	if(__NFUN_114__(Attacker, none))
	{
		Attacker = none;
	}
	ppawn = P2Pawn(Other);
	// End:0x46
	if(__NFUN_119__(ppawn, none))
	{
		pcont = PersonController(ppawn.Controller);
	}
	// End:0x181
	if(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_119__(ppawn, none)))
	{
		// End:0x101
		if(ppawn.bPlayer)
		{
			// End:0x90
			if(MyPawn.bPlayerIsEnemy)
			{
				SetAttacker(ppawn);				
			}
			else
			{
				// End:0xFE
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Weapon(ppawn.Weapon), none), P2Weapon(ppawn.Weapon).bBumpStartsFight), __NFUN_129__(MyPawn.bPlayerIsFriend)), __NFUN_129__(DudeDressedAsCop(ppawn))))
				{
					SetAttacker(ppawn);
				}
			}			
		}
		else
		{
			// End:0x181
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(SameGang(ppawn)), __NFUN_129__(ppawn.bAuthorityFigure)), __NFUN_129__(DudeDressedAsCop(ppawn))), __NFUN_119__(P2Weapon(ppawn.Weapon), none)), P2Weapon(ppawn.Weapon).bBumpStartsFight))
			{
				SetAttacker(ppawn);
			}
		}
	}
	// End:0x23E
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_132__(__NFUN_114__(FPSPawn(Other), Attacker), FriendIsEnemyTarget(P2Pawn(Other)))))
	{
		DangerPos = Other.Location;
		// End:0x1DE
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		InterestPawn = Attacker;
		// End:0x209
		if(MyPawn.bHasViolentWeapon)
		{
			SetNextState('AssessAttacker');			
		}
		else
		{
			// End:0x220
			if(PickScreamingStill())
			{
				SetNextState('ScreamingStill');				
			}
			else
			{
				SetNextState('FleeFromAttacker');
			}
		}
		GotoStateSave('ConfusedByDanger');
		StateChange = 1;
	}
	// End:0x2DB
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_119__(pcont, none)), __NFUN_119__(pcont.Attacker, none)))
	{
		DangerPos = Other.Location;
		// End:0x29F
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			SetupBackStep(128.0000000, 128.0000000);			
		}
		else
		{
			// End:0x2B2
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			InterestPawn = ppawn;
			SetNextState('WatchThreateningPawn');
			GotoStateSave('ConfusedByDanger');
		}
		StateChange = 1;
	}
	// End:0x31C
	if(__NFUN_119__(ppawn, none))
	{
		// End:0x31C
		if(__NFUN_177__(__NFUN_225__(ppawn.Velocity), __NFUN_171__(0.9000000, ppawn.GroundSpeed)))
		{
			InterestIsAnnoyingUs(ppawn, true);
		}
	}
	return;
}
