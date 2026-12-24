// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLZombieController.AttackTarget.DecideAttack

function DecideAttack()
{
	local float Dist;

	// End:0x1E
	if(__NFUN_114__(PLZombie(Pawn), none))
	{
		SmashChance = 0.3330000;		
	}
	else
	{
		SmashChance = PLZombie(Pawn).AttackChanceSmash;
	}
	// End:0x3D3
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_129__(Attacker.bDeleteMe)), __NFUN_151__(Attacker.Health, 0)))
	{
		// End:0x8B
		if(ZPawn.bFloating)
		{
			FindGroundAgain(StateChange);
		}
		// End:0x3D0
		if(__NFUN_154__(int(StateChange), 0))
		{
			Dist = __NFUN_225__(__NFUN_216__(Attacker.Location, ZPawn.Location));
			// End:0x332
			if(__NFUN_176__(Dist, ZPawn.AttackRange.Max))
			{
				// End:0x1C1
				if(__NFUN_176__(Dist, ZPawn.AttackRange.Min))
				{
					userand = __NFUN_195__();
					// End:0x163
					if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_129__(ZPawn.bMissingLegParts), ZPawn.bFloating), ZPawn.HasBothArms()), __NFUN_176__(userand, SmashChance)))
					{
						GotoStateSave('BigSmash');
						bswiped = true;						
					}
					else
					{
						// End:0x19C
						if(__NFUN_130__(__NFUN_176__(userand, 0.5000000), ZPawn.HasLeftArm()))
						{
							GotoStateSave('SwipeLeft');
							bswiped = true;							
						}
						else
						{
							// End:0x1C1
							if(ZPawn.HasRightArm())
							{
								GotoStateSave('SwipeRight');
								bswiped = true;
							}
						}
					}
				}
				// End:0x32F
				if(__NFUN_129__(bswiped))
				{
					// End:0x235
					if(__NFUN_130__(__NFUN_130__(__NFUN_176__(Dist, __NFUN_171__(float(2), ZPawn.AttackRange.Min)), ZPawn.HasLeftArm()), ZPawn.HasRightArm()))
					{
						vomitf = __NFUN_171__(0.2500000, ZPawn.VomitFreq);						
					}
					else
					{
						vomitf = ZPawn.VomitFreq;
					}
					// End:0x263
					if(__NFUN_178__(__NFUN_195__(), vomitf))
					{
						GotoStateSave('VomitAttack');						
					}
					else
					{
						// End:0x29E
						if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
						{
							SetNextState('AttackTarget');
							GotoStateSave('TurretWait');							
						}
						else
						{
							SetNextState('AttackTarget');
							SetEndGoal(Attacker, 70.0000000);
							// End:0x301
							if(__NFUN_132__(__NFUN_132__(ZPawn.bIsDeathCrawling, ZPawn.bWantsToDeathCrawl), ZPawn.bMissingLegParts))
							{
								GotoStateSave('CrawlToAttacker');								
							}
							else
							{
								// End:0x324
								if(__NFUN_176__(__NFUN_195__(), ZPawn.ChargeFreq))
								{
									GotoStateSave('RunToAttacker');									
								}
								else
								{
									GotoStateSave('WalkToAttacker');
								}
							}
						}
					}
				}				
			}
			else
			{
				SetNextState('AttackTarget');
				// End:0x36D
				if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
				{
					GotoStateSave('TurretWait');					
				}
				else
				{
					SetEndGoal(Attacker, 70.0000000);
					// End:0x3C5
					if(__NFUN_132__(__NFUN_132__(ZPawn.bIsDeathCrawling, ZPawn.bWantsToDeathCrawl), ZPawn.bMissingLegParts))
					{
						GotoStateSave('CrawlToAttacker');						
					}
					else
					{
						GotoStateSave('WalkToAttacker');
					}
				}
			}
		}		
	}
	else
	{
		SetAttacker(none);
		// End:0x40A
		if(__NFUN_154__(int(ZPawn.PawnInitialState), int(ZPawn.12)))
		{
			GotoStateSave('ActAsTurret');			
		}
		else
		{
			GotoStateSave('Thinking');
		}
	}
	return;
}

// obj decompile PLPawns.PLZombieController.AttackThisNow

function AttackThisNow()
{
	local @NULL AttackMe;

	// End:0x24
	if(CanAttackThis(AttackMe))
	{
		super.AttackThisNow(AttackMe, bForce, StateChange);
	}
	return;
}

// obj decompile PLPawns.PLZombieController.CanAttackThis

function CanAttackThis()
{
	local @NULL AttackMe;

	// End:0x0D
	if(__NFUN_114__(AttackMe, none))
	{
		return false;
	}
	// End:0x1E
	if(__NFUN_114__(AttackMe, Pawn))
	{
		return false;
	}
	// End:0x3B
	if(__NFUN_130__(__NFUN_119__(AttackMe, none), SameGang(AttackMe)))
	{
		return false;
	}
	// End:0x4D
	if(__NFUN_119__(PLBossPawn(AttackMe), none))
	{
		return false;
	}
	// End:0xBF
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(ZPawn.bPlayerIsFriend, __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 2)), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 9)), __NFUN_119__(PLDude(AttackMe), none)))
	{
		return false;
	}
	return true;
	return;
}

// obj decompile PLPawns.PLZombieController.CheckToDonate.BeginState

function BeginState()
{
	PrintThisState();
	bPreserveMotionValues = false;
	ZPawn.StopAcc();
	return;
}

// obj decompile PLPawns.PLZombieController.CheckToDonate.CheckTalkerAttention

function CheckTalkerAttention()
{
	local byte StateChange;

	// End:0x1B
	if(__NFUN_114__(Pawn(Focus), none))
	{
		bStopListening = true;		
	}
	else
	{
		// End:0x52
		if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Focus.Location, ZPawn.Location)), float(600)))
		{
			bStopListening = true;			
		}
		else
		{
			// End:0x77
			if(__NFUN_129__(CanSeePawn(Pawn(Focus), ZPawn)))
			{
				bStopListening = true;				
			}
			else
			{
				p2p = P2Player(Pawn(Focus).Controller);
				// End:0xBE
				if(__NFUN_132__(__NFUN_114__(p2p, none), __NFUN_129__(p2p.ClipboardReady())))
				{
					bStopListening = true;
				}
			}
		}
	}
	// End:0xDB
	if(bStopListening)
	{
		StateChange = 1;
		UnhookFocus();
		DecideNextState();
	}
	return;
}

// obj decompile PLPawns.PLZombieController.CheckToDonate.DecideNextState

function DecideNextState()
{
	__NFUN_113__('Thinking');
	return;
}

// obj decompile PLPawns.PLZombieController.CheckToDonate.EndState

function EndState()
{
	UnhookFocus();
	ZPawn.ChangePhysicsAnimUpdate(true);
	ZPawn.ChangeAnimation();
	return;
}

// obj decompile PLPawns.PLZombieController.CheckToDonate.UnhookFocus

function UnhookFocus()
{
	local bool bLostInterest;

	CheckP = Pawn(Focus);
	// End:0x67
	if(__NFUN_119__(CheckP, none))
	{
		p2p = P2Player(CheckP.Controller);
		// End:0x67
		if(__NFUN_119__(p2p, none))
		{
			// End:0x57
			if(bLostInterest)
			{
				p2p.LostDonation();
			}
			p2p.InterestPawn = none;
		}
	}
	// End:0x86
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	return;
}

// obj decompile PLPawns.PLZombieController.DonateSetup

function DonateSetup()
{
	local @NULL Talker;

	// End:0x103
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(ZPawn.Physics), int(1)), __NFUN_119__(Attacker, Talker)), __NFUN_114__(FPSPawn(Talker).MyBodyFire, none)), __NFUN_129__(ZPawn.bMissingLimbs)))
	{
		bPreserveMotionValues = true;
		Focus = Talker;
		p2p = P2Player(Talker.Controller);
		// End:0xBD
		if(__NFUN_119__(p2p, none))
		{
			CurrentFloat = p2p.SayTime;
			p2p.InterestPawn = ZPawn;			
		}
		else
		{
			PrintStateError(__NFUN_112__(" Talker was bad in DonateSetup! ", string(Talker)));
			return;
		}
		GotoStateSave('CheckToDonate');
		StateChange = 1;
	}
	return;
}

// obj decompile PLPawns.PLZombieController.GameInfoIsNowValid

simulated function GameInfoIsNowValid()
{
	// End:0xAB
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_132__(__NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 2), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 9))))
	{
		ZPawn.bPlayerIsFriend = true;
		ZPawn.bPlayerIsEnemy = false;
	}
	return;
}

// obj decompile PLPawns.PLZombieController.LookForEnemies

function LookForEnemies()
{
	local byte StateChange;

	// End:0x4E
	foreach ZPawn.__NFUN_310__(Class'FPSGame.FPSPawn', P, 1000.0000000)
	{
		// End:0x4D
		if(CanAttackThis(P))
		{
			AttackThisNow(P, false, StateChange);
			// End:0x4D
			if(__NFUN_155__(int(StateChange), 0))
			{
				// End:0x4E
				break;
			}
		}		
	}	
	return;
}

// obj decompile PLPawns.PLZombieController.MarchToTarget.BeginState

function BeginState()
{
	super.BeginState();
	ZPawn.SetProtesting(false);
	ZPawn.SetMarching(true);
	return;
}

// obj decompile PLPawns.PLZombieController.MarchToTarget.EndState

function EndState()
{
	super.EndState();
	ZPawn.SetMarching(false);
	return;
}

// obj decompile PLPawns.PLZombieController.MarchToTarget.GetHitByDeadThing

function GetHitByDeadThing()
{
	local @NULL DeadThing;

	return;
}

// obj decompile PLPawns.PLZombieController.MarchToTarget.HandleStasisChange

function HandleStasisChange()
{
	return;
}

// obj decompile PLPawns.PLZombieController.MarchToTarget.InterestIsAnnoyingUs

function InterestIsAnnoyingUs()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.PLZombieController.PostBeginPlay

event PostBeginPlay()
{
	super.PostBeginPlay();
	GameInfoIsNowValid();
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.AttackThisNow

function AttackThisNow()
{
	local @NULL AttackMe;

	// End:0x27
	if(CanAttackThis(AttackMe))
	{
		super(PLZombieController).AttackThisNow(AttackMe, bForce, StateChange);		
	}
	else
	{
		InterestPawn = AttackMe;
		Focus = InterestPawn;
		// End:0x68
		if(__NFUN_119__(MyProtestInfo, none))
		{
			MyProtestInfo.DisruptGroup(self, AttackMe, InterestPawn, bTriggeredAttack);
		}
		SetNextState('Thinking');
		GotoStateSave('CheckToDonate', 'AnnoyedWithFocus');
	}
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.BeginState

function BeginState()
{
	super.BeginState();
	ZPawn.SetProtesting(true);
	CurrentFloat = ZPawn.MyLoopPoint.WalkToReductionPct;
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.Bump

event Bump()
{
	local @NULL Other;

	// End:0x50
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_151__(P2Pawn(Other).Health, 0)), P2Pawn(Other).bPlayer))
	{
		InterestIsAnnoyingUs(Other, true);
	}
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.CanWaitOnZombie

function CanWaitOnZombie()
{
	local @NULL CheckMe;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.DoTourettes

function DoTourettes()
{
	local byte StateChange;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.DodgeThinWall

function DodgeThinWall()
{
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.EndState

function EndState()
{
	super.EndState();
	ZPawn.SetProtesting(false);
	ZPawn.DropBoltons(ZPawn.Velocity);
	// End:0x5E
	if(__NFUN_119__(MyProtestInfo, none))
	{
		MyProtestInfo.DisruptGroup(self, Attacker, InterestPawn, bTriggeredAttack);
	}
	// End:0x101
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_119__(Pawn.Weapon.ThirdPersonActor, none)))
	{
		Pawn.Weapon.ThirdPersonActor.SetRelativeLocation(Pawn.Weapon.ThirdPersonRelativeLocation);
		Pawn.Weapon.ThirdPersonActor.SetRelativeRotation(Pawn.Weapon.ThirdPersonRelativeRotation);
	}
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.FindEnemies

function FindEnemies()
{
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.ForceGetDown

function ForceGetDown()
{
	local @NULL Shouter;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.HandleFireInWay

function HandleFireInWay()
{
	local @NULL ThisFire;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.HandleWaitAndMove

static function HandleWaitAndMove()
{
	local @NULL waitguy;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.InterestIsAnnoyingUs

function InterestIsAnnoyingUs()
{
	local @NULL Other;

	// End:0x43
	if(__NFUN_114__(InterestActor, none))
	{
		InterestActor = Other;
		Focus = Other;
		ZPawn.SetMood(4, 1.0000000);
		__NFUN_113__('ProtestToTarget', 'Annoyed');
	}
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.LookForEnemies

function LookForEnemies()
{
	local byte StateChange;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.MarkerIsHere

function MarkerIsHere()
{
	local Class bliphere;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.NextStateAfterGoal

function NextStateAfterGoal()
{
	OldEndGoal = ZPawn.MyLoopPoint;
	ZPawn.MyLoopPoint = ZPawn.MyLoopPoint.NextPoint;
	CurrentFloat = ZPawn.MyLoopPoint.WalkToReductionPct;
	bStraightPath = true;
	SetNextState(__NFUN_284__());
	SetEndGoal(ZPawn.MyLoopPoint, 80.0000000);
	__NFUN_113__(__NFUN_284__(), 'Begin');
	BeginState();
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.ObservePawn

function ObservePawn()
{
	local @NULL LookAtMe;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.ProtestingDisrupted

function ProtestingDisrupted()
{
	local @NULL NewAttacker;

	// End:0x0B
	if(bTriggeredAttack)
	{
		return;
	}
	bTriggeredAttack = true;
	AttackThisNow(NewAttacker);
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.RespondToTalker

function RespondToTalker()
{
	local @NULL Talker;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.SeeWeaponDrop

function SeeWeaponDrop()
{
	local @NULL grabme;

	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.SetActorTarget

function SetActorTarget()
{
	local @NULL Dest;

	// End:0x48
	if(__NFUN_119__(LoopPoint(Dest), none))
	{
		MoveTarget = Dest;
		// End:0x31
		if(__NFUN_129__(bDontSetFocus))
		{
			Focus = MoveTarget;
		}
		UseEndRadius = MoveTarget.CollisionRadius;		
	}
	else
	{
		SetActorTarget(Dest, bStrictCheck);
	}
	return;
}

// obj decompile PLPawns.PLZombieController.ProtestToTarget.Trigger

function Trigger()
{
	local @NULL Other;

	ZPawn.bIgnoresSenses = false;
	ZPawn.bIgnoresHearing = false;
	// End:0x7F
	if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_129__(Attacker.bPlayer)))
	{
		keepp = GetRandomPlayer();
		SetAttacker(keepp.MyPawn);
		InterestPawn = Attacker;
		ProtestingDisrupted(Attacker, InterestPawn, true);
	}
	return;
}

// obj decompile PLPawns.PLZombieController.RampDifficulty

function RampDifficulty()
{
	local float gamediff;

	gamediff = P2GameInfo(Level.Game).GetGameDifficulty();
	diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0x70
	if(__NFUN_119__(PLZombie(Pawn), none))
	{
		__NFUN_184__(diffoffset, PLZombie(Pawn).GenDifficultyMod);
	}
	// End:0xB6
	if(__NFUN_181__(diffoffset, float(0)))
	{
		__NFUN_184__(ZPawn.GenAnimSpeed, __NFUN_171__(diffoffset, 0.0900000));
		ZPawn.DefAnimSpeed = ZPawn.GenAnimSpeed;
	}
	return;
}

// obj decompile PLPawns.PLZombieController.RespondToTalker

function RespondToTalker()
{
	local @NULL Talker;

	// End:0x28
	if(__NFUN_132__(ZPawn.bIgnoresSenses, ZPawn.bIgnoresHearing))
	{
		return;
	}
	// End:0x35
	if(__NFUN_119__(Attacker, none))
	{
		return;
	}
	// End:0x55
	if(__NFUN_154__(int(TalkType), int(1)))
	{
		DonateSetup(Talker, StateChange);
	}
	return;
}

// obj decompile PLPawns.PLZombieController.Thinking.DecideNext

function DecideNext()
{
	local byte StateChange;

	LookForEnemies(StateChange);
	// End:0x1E
	if(__NFUN_154__(int(StateChange), 0))
	{
		super.DecideNext();
	}
	return;
}

// obj decompile PLPawns.PLZombieController.WalkToTarget.InterimChecks

function InterimChecks()
{
	local byte StateChange;

	LookForEnemies(StateChange);
	// End:0x1E
	if(__NFUN_154__(int(StateChange), 0))
	{
		super.InterimChecks();
	}
	return;
}
