// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.RaptorController.AttackTarget.BeginState

function BeginState()
{
	local byte StateChange;

	// End:0x2D
	if(__NFUN_132__(__NFUN_114__(Attacker, none), Attacker.bDeleteMe))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0x118
		if(__NFUN_152__(Attacker.Health, 0))
		{
			CheckForEnemies(512.0000000, StateChange);
			// End:0x118
			if(__NFUN_154__(int(StateChange), 0))
			{
				// End:0x88
				if(__NFUN_130__(__NFUN_119__(PlayerAttackedMe, none), __NFUN_151__(PlayerAttackedMe.Health, 0)))
				{
					GoAfterPlayerAgain();					
				}
				else
				{
					// End:0xA2
					if(__NFUN_176__(__NFUN_195__(), 0.2500000))
					{
						GotoStateSave('Thinking');						
					}
					else
					{
						// End:0x10D
						if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location)), __NFUN_174__(float(70), Attacker.CollisionRadius)))
						{
							SetEndPoint(Attacker.Location, 70.0000000);
							SetNextState('ShredAttack');
							GotoStateSave('RunToAttacker');							
						}
						else
						{
							GotoStateSave('ShredAttack');
						}
					}
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.RaptorController.AttackTarget.GetReadyToReactToDanger

function GetReadyToReactToDanger()
{
	local Class dangerhere;

	return;
}

// obj decompile PLPawns.RaptorController.AttackTarget.StartAttacking

function StartAttacking()
{
	return;
}

// obj decompile PLPawns.RaptorController.AttackTarget.Touch

event Touch()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.CheckDesiredThing

function CheckDesiredThing()
{
	local @NULL DesireMaker;

	return;
}

// obj decompile PLPawns.RaptorController.CheckForEnemies

function CheckForEnemies()
{
	local float RadCheck;

	closest = RadCheck;
	// End:0xCB
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0xCA
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(SameGang(CheckP)), __NFUN_151__(CheckP.Health, 0)), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_119__(CheckP, MyPawn)), __NFUN_119__(CheckP, Hero)))
		{
			Dist = __NFUN_225__(CheckP.Velocity);
			// End:0xCA
			if(__NFUN_176__(Dist, closest))
			{
				AttackMe = CheckP;
			}
		}		
	}	
	// End:0xF5
	if(__NFUN_119__(AttackMe, none))
	{
		SetAttacker(AttackMe);
		SetNextState('RecognizeTarget');
		StateChange = 1;
	}
	return;
}

// obj decompile PLPawns.RaptorController.Idling.AnimEnd

function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x43
	if(__NFUN_154__(Channel, 0))
	{
		GoToHero(true, StateChange);
		// End:0x43
		if(__NFUN_154__(int(StateChange), 0))
		{
			GotoStateSave('Thinking');
		}
	}
	return;
}

// obj decompile PLPawns.RaptorController.Idling.BeginState

function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	StateCount = 0;
	return;
}

// obj decompile PLPawns.RaptorController.Idling.EndState

function EndState()
{
	MyPawn.ChangeAnimation();
	return;
}

// obj decompile PLPawns.RaptorController.InvestigateDeadThing.AnimEnd

function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0xE2
	if(__NFUN_154__(Channel, 0))
	{
		// End:0xDB
		if(__NFUN_130__(__NFUN_119__(InterestActor, none), __NFUN_129__(InterestActor.bDeleteMe)))
		{
			// End:0x80
			if(__NFUN_119__(Pawn(InterestActor), none))
			{
				Pawn(InterestActor).ChunkUp(-1);
				MyPawn.AddHealth(150.0000000);				
			}
			else
			{
				// End:0xBB
				if(__NFUN_119__(Head(InterestActor), none))
				{
					InterestActor.EncroachedBy(Pawn);
					MyPawn.AddHealth(50.0000000);					
				}
				else
				{
					InterestActor.__NFUN_279__();
					MyPawn.AddHealth(50.0000000);
				}
			}
		}
		__NFUN_113__('Thinking');
	}
	return;
}

// obj decompile PLPawns.RaptorController.InvestigateDeadThing.BeginState

event BeginState()
{
	MyPawn.StopAcc();
	// End:0x35
	if(__NFUN_132__(__NFUN_114__(InterestActor, none), InterestActor.bDeleteMe))
	{
		__NFUN_113__('Thinking');
	}
	return;
}

// obj decompile PLPawns.RaptorController.JumpTowardTarget

function JumpTowardTarget()
{
	local @NULL JumpVector;

	Focus = Attacker;
	Pawn.Velocity = JumpVector;
	Pawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	Pawn.__NFUN_3970__(2);
	__NFUN_113__('Jumping');
	return;
}

// obj decompile PLPawns.RaptorController.Jumping.BodyJuiceSquirtedOnMe

function BodyJuiceSquirtedOnMe()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.Jumping.DamagePawnsOnLanding

function DamagePawnsOnLanding()
{
	local @NULL otherpawn;

	// End:0xEE
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', otherpawn, 250.0000000, Pawn.Location)
	{
		// End:0xED
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)), __NFUN_119__(otherpawn, Pawn)))
		{
			GiveUpCount = 0;
			Dir = __NFUN_215__(__NFUN_226__(__NFUN_216__(otherpawn.Location, MyPawn.Location)), __NFUN_252__());
			HitPos = __NFUN_216__(otherpawn.Location, __NFUN_213__(otherpawn.CollisionRadius, Dir));
			otherpawn.TakeDamage(PounceDamage, MyPawn, HitPos, __NFUN_213__(float(1250000), Dir), AttackDamageType);
			MakePeopleScared(Class'MoreGame.AnimalAttackMarker');
		}		
	}	
	return;
}

// obj decompile PLPawns.RaptorController.Jumping.GetHitByDeadThing

function GetHitByDeadThing()
{
	local @NULL DeadThing;

	return;
}

// obj decompile PLPawns.RaptorController.Jumping.GetReadyToReactToDanger

function GetReadyToReactToDanger()
{
	local Class dangerhere;

	return;
}

// obj decompile PLPawns.RaptorController.Jumping.GettingDousedInGas

function GettingDousedInGas()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.Jumping.InterestIsAnnoyingUs

function InterestIsAnnoyingUs()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.Jumping.NextStateAfterGoal

function NextStateAfterGoal()
{
	local @NULL DestPoint;

	bPreserveMotionValues = true;
	// End:0x21
	if(__NFUN_114__(Attacker, none))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0xA9
		if(__NFUN_151__(Attacker.Health, 0))
		{
			DestPoint = __NFUN_215__(__NFUN_213__(float(400), __NFUN_226__(__NFUN_216__(Attacker.Location, MyPawn.Location))), MyPawn.Location);
			RaisePointFromGround(DestPoint, MyPawn);
			SetEndPoint(DestPoint, 50.0000000);
			__NFUN_113__('RunToAttacker');
			SetNextState('AttackTarget');			
		}
		else
		{
			SetEndGoal(Attacker, 50.0000000);
			__NFUN_113__('RunToAttacker');
			SetNextState('AttackTarget');
		}
	}
	return;
}

// obj decompile PLPawns.RaptorController.Jumping.NotifyLanded

event NotifyLanded()
{
	local @NULL HitNormal;

	DamagePawnsOnLanding();
	FPSPawn(Pawn).StopAcc();
	RaptorPawn(Pawn).PlayJumpLanding();
	Pawn.__NFUN_3970__(1);
	Pawn.ChangeAnimation();
	NextStateAfterGoal();
	return true;
	return;
}

// obj decompile PLPawns.RaptorController.Jumping.RespondToTalker

function RespondToTalker()
{
	local @NULL Talker;

	return;
}

// obj decompile PLPawns.RaptorController.Jumping.StartAttacking

function StartAttacking()
{
	return;
}

// obj decompile PLPawns.RaptorController.Jumping.StartledBySomething

function StartledBySomething()
{
	local @NULL Meanie;

	return;
}

// obj decompile PLPawns.RaptorController.MarkerIsHere

function MarkerIsHere()
{
	local Class bliphere;

	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("marker is here", string(bliphere)), string(CreatorPawn)), string(OriginActor)), string(blipLoc)));
	// End:0xD8
	if(__NFUN_130__(__NFUN_258__(bliphere, Class'Postal2Game.DeadBodyMarker'), __NFUN_132__(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)), Attacker.bDeleteMe)))
	{
		InterestPawn = CreatorPawn;
		InterestActor = OriginActor;
		SetEndPoint(InterestActor.Location, 140.0000000);
		// End:0xBF
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		SetNextState('InvestigateDeadThing');
		GotoStateSave('WalkToTarget');		
	}
	else
	{
		super.MarkerIsHere(bliphere, CreatorPawn, OriginActor, blipLoc);
	}
	return;
}

// obj decompile PLPawns.RaptorController.Notify_RaptorBite

function Notify_RaptorBite()
{
	return;
}

// obj decompile PLPawns.RaptorController.Notify_RaptorPounce

function Notify_RaptorPounce()
{
	return;
}

// obj decompile PLPawns.RaptorController.PounceOnTarget.BeginState

event BeginState()
{
	CalcEndGoal();
	super.BeginState();
	Focus = Attacker;
	return;
}

// obj decompile PLPawns.RaptorController.PounceOnTarget.CalcEndGoal

function CalcEndGoal()
{
	local @NULL LeadPos;

	LeadPos = __NFUN_215__(Attacker.Location, __NFUN_212__(Attacker.Velocity, 0.5555560));
	PounceSpeed = __NFUN_171__(Pawn.GroundSpeed, 1.2500000);
	PounceVect = __NFUN_216__(LeadPos, Pawn.Location);
	// End:0x86
	if(__NFUN_177__(__NFUN_225__(PounceVect), PounceSpeed))
	{
		PounceVect = __NFUN_212__(__NFUN_226__(PounceVect), PounceSpeed);
	}
	SetEndGoal(none, 0.0000000);
	SetEndPoint(LeadPos, 0.0000000);
	return;
}

// obj decompile PLPawns.RaptorController.PounceOnTarget.Notify_RaptorPounce

function Notify_RaptorPounce()
{
	local @NULL otherpawn;

	// End:0x160
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', otherpawn, 250.0000000, Pawn.Location)
	{
		// End:0x15F
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)), __NFUN_119__(otherpawn, Pawn)), ShouldAttack(otherpawn)))
		{
			Dir = __NFUN_216__(otherpawn.Location, Pawn.Location);
			Dir.Z = 0.0000000;
			Dir = __NFUN_226__(Dir);
			// End:0x15F
			if(__NFUN_177__(__NFUN_219__(Vector(Pawn.Rotation), Dir), 0.5000000))
			{
				GiveUpCount = 0;
				Dir = __NFUN_215__(__NFUN_226__(__NFUN_216__(otherpawn.Location, MyPawn.Location)), __NFUN_252__());
				HitPos = __NFUN_216__(otherpawn.Location, __NFUN_213__(otherpawn.CollisionRadius, Dir));
				otherpawn.TakeDamage(PounceDamage, MyPawn, HitPos, __NFUN_213__(float(1250000), Dir), AttackDamageType);
				MakePeopleScared(Class'MoreGame.AnimalAttackMarker');
			}
		}		
	}	
	return;
}

// obj decompile PLPawns.RaptorController.PounceOnTarget.Touch

event Touch()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.AnimEnd

function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x29
	if(__NFUN_154__(Channel, 0))
	{
		__NFUN_113__(__NFUN_284__(), 'DoAttack');
	}
	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.BodyJuiceSquirtedOnMe

function BodyJuiceSquirtedOnMe()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.GetHitByDeadThing

function GetHitByDeadThing()
{
	local @NULL DeadThing;

	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.GetReadyToReactToDanger

function GetReadyToReactToDanger()
{
	local Class dangerhere;

	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.GettingDousedInGas

function GettingDousedInGas()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.InterestIsAnnoyingUs

function InterestIsAnnoyingUs()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.RespondToTalker

function RespondToTalker()
{
	local @NULL Talker;

	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.StartAttacking

function StartAttacking()
{
	return;
}

// obj decompile PLPawns.RaptorController.RecognizeTarget.StartledBySomething

function StartledBySomething()
{
	local @NULL Meanie;

	return;
}

// obj decompile PLPawns.RaptorController.RunToAttacker.CantFindPath

function CantFindPath()
{
	local @NULL Dest;

	// End:0x35
	if(ShouldAttemptJump(Attacker.Location, JumpVector, Attacker.CollisionHeight))
	{
		JumpTowardTarget(JumpVector);
	}
	return;
}

// obj decompile PLPawns.RaptorController.RunToAttacker.InterimChecks

function InterimChecks()
{
	local @NULL JumpVector;

	super(RunToTarget).InterimChecks();
	// End:0x3E
	if(ShouldAttemptJump(Attacker.Location, JumpVector, Attacker.CollisionHeight))
	{
		JumpTowardTarget(JumpVector);		
	}
	else
	{
		StateCount = 2;
		CurrentFloat = 0.0000000;
	}
	return;
}

// obj decompile PLPawns.RaptorController.RunToAttacker.Tick

event Tick()
{
	local float dt;

	// End:0x176
	if(__NFUN_130__(__NFUN_155__(StateCount, 2), __NFUN_176__(__NFUN_225__(Velocity), 200.0000000)))
	{
		StateCount = 1;
		// End:0x5E
		if(ShouldAttemptJump(Attacker.Location, JumpVector, Attacker.CollisionHeight))
		{
			JumpTowardTarget(JumpVector);			
		}
		else
		{
			__NFUN_184__(CurrentFloat, dt);
			// End:0x176
			if(__NFUN_177__(CurrentFloat, 1.0000000))
			{
				CurrentFloat = 0.0000000;
				Dest = __NFUN_252__();
				Dest.Z = 0.0000000;
				Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(500), __NFUN_171__(__NFUN_195__(), float(500))), Dest), MyPawn.Location);
				HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
				// End:0x117
				if(__NFUN_119__(HitActor, none))
				{
					MovePointFromWall(HitLocation, HitNormal, MyPawn);					
				}
				else
				{
					HitLocation = Dest;
				}
				RaisePointFromGround(HitLocation, MyPawn);
				Dest = HitLocation;
				SetEndPoint(Dest, 70.0000000);
				// End:0x160
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				SetNextState('AttackTarget');
				GotoStateSave('RunToTarget');
			}
		}
	}
	return;
}

// obj decompile PLPawns.RaptorController.RunToPounce.CantFindPath

function CantFindPath()
{
	local @NULL Dest;

	// End:0x35
	if(ShouldAttemptJump(Attacker.Location, JumpVector, Attacker.CollisionHeight))
	{
		JumpTowardTarget(JumpVector);
	}
	return;
}

// obj decompile PLPawns.RaptorController.RunToPounce.InterimChecks

function InterimChecks()
{
	local @NULL JumpVector;

	super(RunToTarget).InterimChecks();
	// End:0x3E
	if(ShouldAttemptJump(Attacker.Location, JumpVector, Attacker.CollisionHeight))
	{
		JumpTowardTarget(JumpVector);		
	}
	else
	{
		StateCount = 2;
		CurrentFloat = 0.0000000;
	}
	return;
}

// obj decompile PLPawns.RaptorController.RunToPounce.Tick

event Tick()
{
	local float dt;

	// End:0x176
	if(__NFUN_130__(__NFUN_155__(StateCount, 2), __NFUN_176__(__NFUN_225__(Velocity), 200.0000000)))
	{
		StateCount = 1;
		// End:0x5E
		if(ShouldAttemptJump(Attacker.Location, JumpVector, Attacker.CollisionHeight))
		{
			JumpTowardTarget(JumpVector);			
		}
		else
		{
			__NFUN_184__(CurrentFloat, dt);
			// End:0x176
			if(__NFUN_177__(CurrentFloat, 1.0000000))
			{
				CurrentFloat = 0.0000000;
				Dest = __NFUN_252__();
				Dest.Z = 0.0000000;
				Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(500), __NFUN_171__(__NFUN_195__(), float(500))), Dest), MyPawn.Location);
				HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
				// End:0x117
				if(__NFUN_119__(HitActor, none))
				{
					MovePointFromWall(HitLocation, HitNormal, MyPawn);					
				}
				else
				{
					HitLocation = Dest;
				}
				RaisePointFromGround(HitLocation, MyPawn);
				Dest = HitLocation;
				SetEndPoint(Dest, 70.0000000);
				// End:0x160
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				SetNextState('AttackTarget');
				GotoStateSave('RunToTarget');
			}
		}
	}
	return;
}

// obj decompile PLPawns.RaptorController.ShouldAttack

function ShouldAttack()
{
	local @NULL AttackMe;

	return __NFUN_129__(SameGang(AttackMe));
	return;
}

// obj decompile PLPawns.RaptorController.ShouldAttemptJump

function ShouldAttemptJump()
{
	local @NULL Destination;

	// End:0x2D
	if(__NFUN_176__(__NFUN_186__(__NFUN_175__(Pawn.Location.Z, Destination.Z)), 100.0000000))
	{
		return false;
	}
	TraceDest = Destination;
	__NFUN_184__(TraceDest.Z, __NFUN_171__(CollisionHeight, 1.2000000));
	// End:0x6D
	if(__NFUN_129__(__NFUN_548__(TraceDest, Pawn.Location)))
	{
		return false;
	}
	JumpVector = __NFUN_216__(Pawn.Location, Destination);
	ZDist = JumpVector.Z;
	JumpVector.Z = 0.0000000;
	XYDist = __NFUN_225__(JumpVector);
	JumpVector = __NFUN_214__(JumpVector, XYDist);
	// End:0x107
	if(__NFUN_179__(Pawn.PhysicsVolume.Gravity.Z, float(0)))
	{
		__NFUN_182__(JumpVector.X, Pawn.GroundSpeed);
		return true;
	}
	ReachTime = __NFUN_172__(XYDist, Pawn.GroundSpeed);
	JumpVector.Z = __NFUN_175__(__NFUN_172__(ZDist, ReachTime), __NFUN_171__(__NFUN_171__(0.5000000, Pawn.PhysicsVolume.Gravity.Z), ReachTime));
	// End:0x268
	if(__NFUN_130__(__NFUN_178__(JumpVector.Z, Pawn.JumpZ), __NFUN_181__(Pawn.PhysicsVolume.Gravity.Z, 0.0000000)))
	{
		ReachTime = __NFUN_172__(__NFUN_174__(__NFUN_171__(-1.0000000, Pawn.JumpZ), __NFUN_193__(__NFUN_174__(__NFUN_171__(Pawn.JumpZ, Pawn.JumpZ), __NFUN_171__(__NFUN_171__(2.0000000, Pawn.PhysicsVolume.Gravity.Z), ZDist)))), Pawn.PhysicsVolume.Gravity.Z);
		ReachTime = __NFUN_245__(ReachTime, 0.0500000);
		XYSpeed = __NFUN_244__(Pawn.GroundSpeed, __NFUN_172__(XYDist, ReachTime));		
	}
	else
	{
		return false;
	}
	__NFUN_182__(JumpVector.X, __NFUN_169__(XYSpeed));
	__NFUN_182__(JumpVector.Y, __NFUN_169__(XYSpeed));
	JumpVector.Z = Pawn.JumpZ;
	return true;
	return;
}

// obj decompile PLPawns.RaptorController.ShredAttack.AnimEnd

function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0xDF
	if(__NFUN_154__(Channel, 0))
	{
		// End:0xB2
		if(__NFUN_130__(__NFUN_129__(Attacker.bDeleteMe), __NFUN_178__(Attacker.CollisionHeight, Class'People.DogPawn'.default.CollisionHeight)))
		{
			Attacker.ChunkUp(Attacker.Health);
			SetAttacker(none);
			// End:0xA4
			if(__NFUN_130__(__NFUN_119__(PlayerAttackedMe, none), __NFUN_151__(PlayerAttackedMe.Health, 0)))
			{
				GoAfterPlayerAgain();				
			}
			else
			{
				GotoStateSave('Standing');
			}			
		}
		else
		{
			// End:0xD4
			if(__NFUN_151__(Attacker.Health, 0))
			{
				GotoStateSave('AttackTarget');				
			}
			else
			{
				GotoStateSave('Standing');
			}
		}
	}
	return;
}

// obj decompile PLPawns.RaptorController.ShredAttack.BeginState

function BeginState()
{
	PrintThisState();
	// End:0x33
	if(__NFUN_132__(__NFUN_114__(Attacker, none), Attacker.bDeleteMe))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		Focus = Attacker;
		MyPawn.PlayAttack1();
		MyPawn.StopAcc();
		bHurtTarget = false;
	}
	return;
}

// obj decompile PLPawns.RaptorController.ShredAttack.Notify_RaptorBite

function Notify_RaptorBite()
{
	local @NULL otherpawn;

	// End:0x160
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', otherpawn, 250.0000000, Pawn.Location)
	{
		// End:0x15F
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)), __NFUN_119__(otherpawn, Pawn)), ShouldAttack(otherpawn)))
		{
			Dir = __NFUN_216__(otherpawn.Location, Pawn.Location);
			Dir.Z = 0.0000000;
			Dir = __NFUN_226__(Dir);
			// End:0x15F
			if(__NFUN_177__(__NFUN_219__(Vector(Pawn.Rotation), Dir), 0.5000000))
			{
				GiveUpCount = 0;
				Dir = __NFUN_215__(__NFUN_226__(__NFUN_216__(otherpawn.Location, MyPawn.Location)), __NFUN_252__());
				HitPos = __NFUN_216__(otherpawn.Location, __NFUN_213__(otherpawn.CollisionRadius, Dir));
				otherpawn.TakeDamage(BiteDamage, MyPawn, HitPos, __NFUN_213__(float(1250000), Dir), AttackDamageType);
				MakePeopleScared(Class'MoreGame.AnimalAttackMarker');
			}
		}		
	}	
	return;
}

// obj decompile PLPawns.RaptorController.ShredAttack.Touch

event Touch()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorController.StartAttacking

function StartAttacking()
{
	GotoStateSave('RecognizeTarget');
	return;
}

// obj decompile PLPawns.RaptorController.Thinking.BeginState

function BeginState()
{
	super.BeginState();
	// End:0x1D
	if(__NFUN_119__(MyBone, none))
	{
		MyBone.__NFUN_279__();
	}
	MyBone = none;
	PreviousActor = none;
	MyPawn.ChangeAnimation();
	return;
}

// obj decompile PLPawns.RaptorController.damageAttitudeTo

function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2A4
	if(__NFUN_177__(Damage, float(0)))
	{
		MyPawn.PlayHurtSound();
		// End:0x33
		if(__NFUN_129__(ShouldAttack(FPSPawn(Other))))
		{
			return;
		}
		// End:0x1A4
		if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(Other, Pawn)))
		{
			// End:0x71
			if(__NFUN_114__(Other, Hero))
			{
				GotoStateSave('RunAway');				
			}
			else
			{
				OldAttacker = Attacker;
				SetAttacker(FPSPawn(Other));
				// End:0xA1
				if(__NFUN_114__(OldAttacker, none))
				{
					__NFUN_113__('RecognizeTarget');					
				}
				else
				{
					// End:0x1A1
					if(__NFUN_179__(Damage, float(50)))
					{
						Dest = __NFUN_252__();
						Dest.Z = 0.0000000;
						Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(300), __NFUN_171__(__NFUN_195__(), float(300))), Dest), MyPawn.Location);
						HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
						// End:0x142
						if(__NFUN_119__(HitActor, none))
						{
							MovePointFromWall(HitLocation, HitNormal, MyPawn);							
						}
						else
						{
							HitLocation = Dest;
						}
						RaisePointFromGround(HitLocation, MyPawn);
						Dest = HitLocation;
						SetEndPoint(Dest, 70.0000000);
						// End:0x18B
						if(__NFUN_281__('LegMotionToTarget'))
						{
							bPreserveMotionValues = true;
						}
						SetNextState('AttackTarget');
						GotoStateSave('RunningScared');
					}
				}
			}			
		}
		else
		{
			// End:0x2A4
			if(__NFUN_179__(Damage, float(50)))
			{
				Dest = __NFUN_252__();
				Dest.Z = 0.0000000;
				Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(300), __NFUN_171__(__NFUN_195__(), float(300))), Dest), MyPawn.Location);
				HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
				// End:0x245
				if(__NFUN_119__(HitActor, none))
				{
					MovePointFromWall(HitLocation, HitNormal, MyPawn);					
				}
				else
				{
					HitLocation = Dest;
				}
				RaisePointFromGround(HitLocation, MyPawn);
				Dest = HitLocation;
				SetEndPoint(Dest, 70.0000000);
				// End:0x28E
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				SetNextState('AttackTarget');
				GotoStateSave('RunningScared');
			}
		}
	}
	return;
}
