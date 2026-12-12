Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.GetReadyToReactToDanger'
function GetReadyToReactToDanger()
{
	local Class dangerhere;

	// End:0x28
	if(__NFUN_132__(MyPawn.bIgnoresSenses, MyPawn.bIgnoresHearing))
	{
		return;
	}
	// End:0x128
	if(__NFUN_130__(__NFUN_119__(CreatorPawn, none), CreatorPawn.__NFUN_303__('AWZombie')))
	{
		// End:0xE5
		if(MyPawn.bHasViolentWeapon)
		{
			MyPawn.DropBoltons(MyPawn.Velocity);
			SetAttacker(CreatorPawn);
			MakeMoreAlert();
			SaveAttackerData(CreatorPawn);
			PrintDialogue("Animals must die!");
			Say(MyPawn.myDialog.lStartAttackingAnimal);
			GotoStateSave('ShootAtAttacker', 'WaitTillFacing');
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
	}
	// End:0x1A7
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), CreatorPawn.__NFUN_303__('DogPawn')), P2MoCapPawn(Pawn).bDogFriend), __NFUN_119__(AnimalController(CreatorPawn.Controller), none)), __NFUN_119__(AnimalController(CreatorPawn.Controller).Attacker, MyPawn)))
	{
		return;
	}
	// End:0x335
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_114__(Attacker, CreatorPawn)), __NFUN_119__(AnimalPawn(CreatorPawn), none)))
	{
		// End:0x240
		if(__NFUN_129__(dangerhere.default.bCreatorIsAttacker))
		{
			InterestPawn = CreatorPawn;
			DangerPos = blipLoc;
			LastAttackerPos = DangerPos;
			SetNextState('WatchForViolence');
			// End:0x228
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			GotoStateSave('ConfusedByDanger');
			StateChange = 1;
			return;			
		}
		else
		{
			// End:0x2DC
			if(MyPawn.bHasViolentWeapon)
			{
				MyPawn.DropBoltons(MyPawn.Velocity);
				SetAttacker(CreatorPawn);
				MakeMoreAlert();
				SaveAttackerData(CreatorPawn);
				PrintDialogue("Animals must die!");
				Say(MyPawn.myDialog.lStartAttackingAnimal);
				GotoStateSave('ShootAtAttacker', 'WaitTillFacing');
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
	// End:0x37E
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), MyPawn.bPlayerIsFriend), CreatorPawn.bPlayer))
	{
		LastAttackedTime = Level.TimeSeconds;
		return;
	}
	// End:0x46A
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), __NFUN_132__(__NFUN_132__(__NFUN_114__(OriginActor, none), __NFUN_114__(OriginActor, CreatorPawn)), OriginActor.__NFUN_303__('AWZombie'))), ZombiePerimeterCheck(blipLoc)))
	{
		InterestPawn = CreatorPawn;
		DangerPos = blipLoc;
		LastAttackerPos = CreatorPawn.Location;
		SetNextState('WatchForViolence');
		// End:0x415
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		// End:0x445
		if(__NFUN_548__(MyPawn.Location, CreatorPawn.Location))
		{
			GotoStateSave('ConfusedByDanger');			
		}
		else
		{
			SetEndPoint(LastAttackerPos, 70.0000000);
			GotoStateSave('RunToTarget');
		}
		StateChange = 1;
		return;
	}
	// End:0x539
	if(__NFUN_129__(MyPawn.bHasViolentWeapon))
	{
		// End:0x539
		if(__NFUN_129__(FriendWithMe(CreatorPawn)))
		{
			SetAttacker(CreatorPawn);
			DangerPos = blipLoc;
			Dir = __NFUN_216__(MyPawn.Location, DangerPos);
			Dir.Z = 0.0000000;
			CurrentDist = __NFUN_225__(Dir);
			UseSafeRangeMin = __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin));
			GotoStateSave('FleeFromDanger');
			StateChange = 1;
			LastAttackedTime = Level.TimeSeconds;
			return;
		}
	}
	// End:0x677
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(dangerhere, Class'Postal2Game.PawnShotMarker'), __NFUN_119__(Attacker, none)), __NFUN_114__(CreatorPawn, Attacker)))
	{
		// End:0x60D
		if(OriginActor.__NFUN_303__('AWZombie'))
		{
			MyPawn.DropBoltons(MyPawn.Velocity);
			SetAttacker(FPSPawn(OriginActor));
			MakeMoreAlert();
			SaveAttackerData(FPSPawn(OriginActor));
			PrintDialogue("Animals must die!");
			Say(MyPawn.myDialog.lStartAttackingAnimal);
			GotoStateSave('ShootAtAttacker', 'WaitTillFacing');
			StateChange = 1;
			return;
		}
		// End:0x655
		if(__NFUN_132__(__NFUN_129__(DudeDressedAsCop(CreatorPawn)), OriginActor.__NFUN_303__('Police')))
		{
			GotoStateSave('ShootAtAttacker');
			LastAttackedTime = Level.TimeSeconds;			
		}
		else
		{
			TryToCauseInterference(CreatorPawn, FPSPawn(OriginActor));
		}
		StateChange = 1;
		return;		
	}
	else
	{
		// End:0xBD8
		if(__NFUN_119__(CreatorPawn, none))
		{
			// End:0xA59
			if(__NFUN_129__(FriendWithMe(CreatorPawn)))
			{
				DangerPos = blipLoc;
				// End:0x7C5
				if(DudeDressedAsCop(CreatorPawn))
				{
					LastAttackedTime = Level.TimeSeconds;
					DangerPos = blipLoc;
					// End:0x73A
					if(__NFUN_129__(__NFUN_548__(MyPawn.Location, blipLoc)))
					{
						// End:0x72C
						if(__NFUN_178__(__NFUN_225__(__NFUN_216__(CreatorPawn.Location, MyPawn.Location)), Class'Postal2Game.GunfireMarker'.default.CollisionRadius))
						{
							DangerPos = CreatorPawn.Location;
						}
						GotoStateSave('PrepRunToInvestigate');						
					}
					else
					{
						// End:0x7A2
						if(__NFUN_114__(dangerhere, Class'Postal2Game.PawnShotMarker'))
						{
							// End:0x78A
							if(OriginActor.__NFUN_303__('Police'))
							{
								SetAttacker(CreatorPawn);
								GotoStateSave('ShootAtAttacker');
								LastAttackedTime = Level.TimeSeconds;								
							}
							else
							{
								TryToCauseInterference(CreatorPawn, FPSPawn(OriginActor));
							}							
						}
						else
						{
							InterestPawn = CreatorPawn;
							GotoStateSave('WatchACop');
						}
						StateChange = 1;
						return;
					}					
				}
				else
				{
					// End:0x89B
					if(__NFUN_114__(dangerhere, Class'Postal2Game.PropBreakMarker'))
					{
						// End:0x844
						if(__NFUN_548__(MyPawn.Location, CreatorPawn.Location))
						{
							DangerPos = blipLoc;
							SetAttacker(CreatorPawn);
							InterestPawn = CreatorPawn;
							GotoStateSave(GetAggressiveState());
							StateChange = 1;
							LastAttackedTime = Level.TimeSeconds;
							return;							
						}
						else
						{
							InterestPawn = CreatorPawn;
							DangerPos = blipLoc;
							LastAttackerPos = DangerPos;
							SetNextState('WatchForViolence');
							// End:0x883
							if(__NFUN_281__('LegMotionToTarget'))
							{
								bPreserveMotionValues = true;
							}
							GotoStateSave('ConfusedByDanger');
							StateChange = 1;
							return;
						}						
					}
					else
					{
						// End:0x90D
						if(__NFUN_258__(dangerhere, Class'Postal2Game.MeleeHitNothingMarker'))
						{
							// End:0x908
							if(__NFUN_114__(InterestPawn, none))
							{
								InterestPawn = CreatorPawn;
								DangerPos = blipLoc;
								LastAttackerPos = DangerPos;
								SetNextState('WatchForViolence');
								// End:0x8F5
								if(__NFUN_281__('LegMotionToTarget'))
								{
									bPreserveMotionValues = true;
								}
								GotoStateSave('ConfusedByDanger');
								StateChange = 1;
							}
							return;							
						}
						else
						{
							// End:0x9D1
							if(dangerhere.default.bCreatorIsAttacker)
							{
								SetAttacker(CreatorPawn);
								InterestPawn = CreatorPawn;
								// End:0x9A5
								if(__NFUN_129__(__NFUN_548__(MyPawn.Location, blipLoc)))
								{
									// End:0x997
									if(__NFUN_178__(__NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location)), Class'Postal2Game.GunfireMarker'.default.CollisionRadius))
									{
										DangerPos = Attacker.Location;
									}
									GotoStateSave('PrepRunToInvestigate');									
								}
								else
								{
									GotoStateSave('RecognizeNearbyShooter');
								}
								StateChange = 1;
								LastAttackedTime = Level.TimeSeconds;
								return;								
							}
							else
							{
								// End:0xA41
								if(__NFUN_129__(__NFUN_548__(MyPawn.Location, blipLoc)))
								{
									// End:0xA33
									if(__NFUN_178__(__NFUN_225__(__NFUN_216__(CreatorPawn.Location, MyPawn.Location)), Class'Postal2Game.GunfireMarker'.default.CollisionRadius))
									{
										DangerPos = CreatorPawn.Location;
									}
									GotoStateSave('PrepRunToInvestigate');									
								}
								else
								{
									GotoStateSave('RecognizeNearbyShooter');
								}
								StateChange = 1;
								return;
							}
						}
					}
				}				
			}
			else
			{
				// End:0xBD8
				if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)))
				{
					// End:0xAA6
					if(__NFUN_114__(dangerhere, Class'MoreGame.AuthorityOrderMarker'))
					{
						CheckAuthorityYell(CreatorPawn, blipLoc);
						StateChange = 1;
						return;						
					}
					else
					{
						GainPartnersKnowledge(PersonController(CreatorPawn.Controller), Worked, AttackingDudeCop);
						// End:0xB3D
						if(__NFUN_130__(__NFUN_154__(int(AttackingDudeCop), 1), FriendWithMe(CreatorPawn)))
						{
							InterestPawn = PersonController(CreatorPawn.Controller).Attacker;
							SetAttacker(InterestPawn);
							GotoStateSave('AssessAttacker');
							StateChange = 1;
							LastAttackedTime = Level.TimeSeconds;							
						}
						else
						{
							// End:0xB8C
							if(__NFUN_154__(int(AttackingDudeCop), 1))
							{
								InterestPawn = CreatorPawn;
								SetAttacker(CreatorPawn);
								GotoStateSave('AssessAttacker');
								StateChange = 1;
								LastAttackedTime = Level.TimeSeconds;
								return;								
							}
							else
							{
								// End:0xBD8
								if(__NFUN_130__(__NFUN_154__(int(Worked), 1), __NFUN_129__(MyPawn.bTeamLeader)))
								{
									GotoStateSave('AssessAttacker');
									StateChange = 1;
									LastAttackedTime = Level.TimeSeconds;
									return;
								}
							}
						}
					}
				}
			}
		}
	}
	LastAttackedTime = Level.TimeSeconds;
	return;
	return;
}
