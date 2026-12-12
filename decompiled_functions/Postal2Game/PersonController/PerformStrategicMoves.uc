Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PerformStrategicMoves'
function PerformStrategicMoves()
{
	local bool bForce;

	// End:0x2EB
	if(__NFUN_155__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
	{
		TotalViolenceRank = int(P2Weapon(MyPawn.Weapon).ViolenceRank);
		UseMinRange = P2Weapon(MyPawn.Weapon).MinRange;
		// End:0xE1
		if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_119__(Attacker.Weapon, none)))
		{
			TotalViolenceRank = __NFUN_145__(__NFUN_146__(TotalViolenceRank, int(P2Weapon(Attacker.Weapon).ViolenceRank)), 2);
			UseMinRange = __NFUN_174__(UseMinRange, P2Weapon(Attacker.Weapon).MinRange);
		}
		TotalViolenceRank = int(P2Weapon(MyPawn.Weapon).FindViolenceRatio(float(TotalViolenceRank)));
		// End:0x2B1
		if(__NFUN_130__(__NFUN_129__(bForce), __NFUN_132__(__NFUN_132__(__NFUN_132__(bForceBackUp, MyPawn.Weapon.bMeleeWeapon), __NFUN_178__(__NFUN_195__(), MyPawn.Champ)), __NFUN_178__(__NFUN_195__(), float(TotalViolenceRank)))))
		{
			Dir = __NFUN_216__(LastAttackerPos, MyPawn.Location);
			DistToAttacker = __NFUN_225__(Dir);
			// End:0x23C
			if(__NFUN_176__(DistToAttacker, UseMinRange))
			{
				checkpoint = __NFUN_216__(MyPawn.Location, __NFUN_213__(UseMinRange, __NFUN_226__(Dir)));
				GetMovePointOrHugWalls(checkpoint, MyPawn.Location, UseSafeRangeMin, true);
				SetEndPoint(checkpoint, 70.0000000);
				SetNextState('ShootAtAttacker', 'FaceHimBeforeLook');
				bStraightPath = UseStraightPath();
				MyPawn.SetMood(0, 1.0000000);
				GotoStateSave('RunToTargetIgnoreAll');
				StateChange = 1;
				return;				
			}
			else
			{
				// End:0x2B1
				if(__NFUN_177__(DistToAttacker, MyPawn.Weapon.MaxRange))
				{
					SetEndPoint(LastAttackerPos, MyPawn.Weapon.MaxRange);
					SetNextState('ShootAtAttacker', 'FaceHimBeforeLook');
					bStraightPath = UseStraightPath();
					GotoStateSave('RunToAttacker');
					StateChange = 1;
					return;
				}
			}
		}
		// End:0x2EB
		if(__NFUN_132__(__NFUN_178__(__NFUN_195__(), MyPawn.WillDodge), bForce))
		{
			StrategicSideStep(StateChange);
			// End:0x2EB
			if(__NFUN_154__(int(StateChange), 1))
			{
				return;
			}
		}
	}
	// End:0x3FF
	if(__NFUN_132__(__NFUN_178__(__NFUN_195__(), MyPawn.WillKneel), bForce))
	{
		// End:0x3EF
		if(__NFUN_129__(MyPawn.bIsCrouched))
		{
			// End:0x3DC
			if(__NFUN_132__(__NFUN_130__(__NFUN_119__(Attacker, none), Attacker.HasPantsDown()), __NFUN_130__(__NFUN_119__(P2Weapon(MyPawn.Weapon), none), __NFUN_132__(P2Weapon(MyPawn.Weapon).bThrownByFiring, P2Weapon(MyPawn.Weapon).bMeleeWeapon))))
			{
				// End:0x3D9
				if(__NFUN_155__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
				{
					StrategicSideStep(StateChange);
					// End:0x3D9
					if(__NFUN_154__(int(StateChange), 1))
					{
						return;
					}
				}				
			}
			else
			{
				MyPawn.ShouldCrouch(true);
			}			
		}
		else
		{
			MyPawn.ShouldCrouch(false);
		}
	}
	return;
}
