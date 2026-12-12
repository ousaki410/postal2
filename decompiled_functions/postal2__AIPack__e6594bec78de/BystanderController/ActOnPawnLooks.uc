Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0x14
	if(MyPawn.bIgnoresSenses)
	{
		return;
	}
	// End:0xFC
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).TheGameState.bCopKilla, IsACop(P2Pawn(LookAtMe))))
	{
		// End:0xFC
		if(MyPawn.bHasViolentWeapon)
		{
			// End:0xA1
			if(__NFUN_114__(Attacker, none))
			{
				InterestPawn = LookAtMe;
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				GotoStateSave('SightedHatedGuy');
				StateChange = 1;				
			}
			else
			{
				// End:0xFA
				if(__NFUN_129__(__NFUN_281__('SightedHatedGuy')))
				{
					MyPawn.DropBoltons(MyPawn.Velocity);
					SetAttacker(LookAtMe);
					MakeMoreAlert();
					SaveAttackerData(LookAtMe);
					GotoStateSave('RecognizeAttacker');
					StateChange = 1;
				}
			}
			return;
		}
	}
	// End:0x1EF
	if(LookAtMe.__NFUN_303__('AWZombie'))
	{
		// End:0x1AC
		if(MyPawn.bHasViolentWeapon)
		{
			MyPawn.DropBoltons(MyPawn.Velocity);
			SetAttacker(LookAtMe);
			MakeMoreAlert();
			SaveAttackerData(LookAtMe);
			PrintDialogue("Animals must die!");
			Say(MyPawn.myDialog.lStartAttackingAnimal);
			GotoStateSave('ShootAtAttacker', 'WaitTillFacing');
			StateChange = 1;			
		}
		else
		{
			GenSafeRangeMin();
			InterestPawn = LookAtMe;
			SetAttacker(InterestPawn);
			DangerPos = Attacker.Location;
			GotoStateSave('FleeFromAttacker');
			StateChange = 1;
		}
	}
	// End:0x250
	if(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_119__(LookAtMe.MyBodyFire, none)))
	{
		GenSafeRangeMin();
		DangerPos = LookAtMe.Location;
		MakeMoreAlert();
		InterestPawn = LookAtMe;
		GotoStateSave('WatchGuyOnFire');
		StateChange = 1;
		return;
	}
	// End:0x31F
	if(__NFUN_119__(AnimalPawn(LookAtMe), none))
	{
		// End:0x31D
		if(AnimalPawn(LookAtMe).bDangerous)
		{
			// End:0x2D8
			if(MyPawn.bHasViolentWeapon)
			{
				MyPawn.DropBoltons(MyPawn.Velocity);
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				SaveAttackerData(LookAtMe);
				GotoStateSave('RecognizeAttacker');
				StateChange = 1;				
			}
			else
			{
				GenSafeRangeMin();
				InterestPawn = LookAtMe;
				SetAttacker(InterestPawn);
				DangerPos = Attacker.Location;
				GotoStateSave('FleeFromAttacker');
				StateChange = 1;
				return;
			}
		}
		return;
	}
	// End:0x43C
	if(__NFUN_130__(__NFUN_130__(MyPawn.bPlayerIsEnemy, LookAtMe.bPlayer), DudeDressedAsDude(LookAtMe)))
	{
		// End:0x402
		if(MyPawn.bHasViolentWeapon)
		{
			// End:0x3A4
			if(__NFUN_114__(Attacker, none))
			{
				InterestPawn = LookAtMe;
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				GotoStateSave('SightedHatedGuy');
				StateChange = 1;				
			}
			else
			{
				// End:0x3FD
				if(__NFUN_129__(__NFUN_281__('SightedHatedGuy')))
				{
					MyPawn.DropBoltons(MyPawn.Velocity);
					SetAttacker(LookAtMe);
					MakeMoreAlert();
					SaveAttackerData(LookAtMe);
					GotoStateSave('RecognizeAttacker');
					StateChange = 1;
				}
			}
			return;			
		}
		else
		{
			DangerPos = LookAtMe.Location;
			GenSafeRangeMin();
			InterestPawn = LookAtMe;
			GotoStateSave('ShyToSafeDistance');
			StateChange = 1;
			return;
		}
	}
	// End:0x471
	if(__NFUN_130__(__NFUN_130__(LookAtMe.bPlayer, __NFUN_114__(PlayerAttackedMe, none)), MyPawn.bPlayerIsFriend))
	{
		return;
	}
	CheckForIntruder(LookAtMe, StateChange);
	// End:0x490
	if(__NFUN_154__(int(StateChange), 1))
	{
		return;
	}
	p2weap = P2Weapon(LookAtMe.Weapon);
	// End:0x879
	if(__NFUN_119__(p2weap, none))
	{
		// End:0x524
		if(__NFUN_130__(SameGang(LookAtMe), ConcernedAboutWeapon(p2weap)))
		{
			// End:0x522
			if(__NFUN_114__(Attacker, none))
			{
				// End:0x522
				if(__NFUN_130__(GainGangMemberKnowledge(PersonController(LookAtMe.Controller)), MyPawn.bHasViolentWeapon))
				{
					GotoStateSave('AssessAttacker');
					StateChange = 1;
					return;
				}
			}
			return;
		}
		// End:0x879
		if(__NFUN_130__(__NFUN_130__(WeaponTurnedToUs(LookAtMe, MyPawn), __NFUN_129__(P2Pawn(LookAtMe).bAuthorityFigure)), __NFUN_129__(ZombiePerimeterCheck(LookAtMe.Location))))
		{
			Dir = __NFUN_216__(LookAtMe.Location, MyPawn.Location);
			Dist = __NFUN_225__(Dir);
			// End:0x879
			if(__NFUN_176__(Dist, p2weap.RecognitionDist))
			{
				// End:0x5FE
				if(__NFUN_130__(MyPawn.bScaredOfPantsDown, LookAtMe.HasPantsDown()))
				{
					HandlePantsDown(LookAtMe, StateChange);
					// End:0x5FB
					if(__NFUN_154__(int(StateChange), 1))
					{
						return;
					}					
				}
				else
				{
					// End:0x66A
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Weapon(LookAtMe.Weapon), none), P2Weapon(LookAtMe.Weapon).bWeaponIsGross), __NFUN_176__(__NFUN_195__(), 0.2500000)))
					{
						InterestPawn = LookAtMe;
						GotoStateSave('WatchGuyWithCowhead');
						StateChange = 1;
						return;						
					}
					else
					{
						// End:0x6CE
						if(DudeDressedAsCop(LookAtMe))
						{
							// End:0x6CB
							if(ConcernedAboutCopWeapon(p2weap))
							{
								// End:0x696
								if(__NFUN_281__('ProtestToTarget'))
								{
									return;									
								}
								else
								{
									// End:0x6CB
									if(__NFUN_178__(__NFUN_195__(), MyPawn.Curiosity))
									{
										InterestPawn = LookAtMe;
										GotoStateSave('WatchACop');
										StateChange = 1;
										return;
									}
								}
							}							
						}
						else
						{
							// End:0x879
							if(ConcernedAboutWeapon(p2weap))
							{
								MyPawn.DropBoltons(MyPawn.Velocity);
								// End:0x7E4
								if(__NFUN_130__(__NFUN_177__(MyPawn.Cajones, __NFUN_195__()), MyPawn.bHasViolentWeapon))
								{
									// End:0x7A1
									if(__NFUN_130__(FreakedAboutWeapon(p2weap), __NFUN_132__(__NFUN_132__(LookAtMe.bPlayer, MyPawn.bGunCrazy), FriendIsEnemyTarget(P2Pawn(LookAtMe)))))
									{
										SetAttacker(LookAtMe);
										MakeMoreAlert();
										SaveAttackerData(LookAtMe);
										GotoStateSave('RecognizeAttacker');
										StateChange = 1;
										return;										
									}
									else
									{
										GenSafeRangeMin();
										DangerPos = LookAtMe.Location;
										MakeMoreAlert();
										InterestPawn = LookAtMe;
										GotoStateSave('WatchThreateningPawn');
										StateChange = 1;
										return;
									}									
								}
								else
								{
									CurrentDist = Dist;
									UseSafeRangeMin = __NFUN_171__(__NFUN_171__(float(p2weap.ViolenceRank), 0.3000000), __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin)));
									InterestPawn = LookAtMe;
									MakeMoreAlert();
									// End:0x864
									if(PickScreamingStill())
									{
										GotoStateSave('ScreamingStill');										
									}
									else
									{
										GotoStateSave('ShyToSafeDistance');
									}
									StateChange = 1;
									return;
								}
							}
						}
					}
				}
			}
		}
	}
	bIsGimp = PersonDressedAsGimp(LookAtMe);
	// End:0x90E
	if(__NFUN_132__(__NFUN_177__(MyPawn.Talkative, __NFUN_195__()), bIsGimp))
	{
		// End:0x90E
		if(__NFUN_132__(__NFUN_114__(p2weap, none), __NFUN_130__(__NFUN_129__(ConcernedAboutWeapon(p2weap)), __NFUN_129__(LookAtMe.HasPantsDown()))))
		{
			TryToGreetPasserby(LookAtMe, bIsGimp, DudeDressedAsCop(LookAtMe), StateChange);
			// End:0x90E
			if(__NFUN_154__(int(StateChange), 1))
			{
				return;
			}
		}
	}
	// End:0x92B
	if(LookAtMe.bPlayer)
	{
		HandlePlayerSightReaction(LookAtMe);
	}
	// End:0x940
	if(__NFUN_114__(Attacker, LookAtMe))
	{
		SaveAttackerData();
	}
	return;
	return;
}
