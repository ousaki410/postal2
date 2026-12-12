Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.GetReadyToReactToDanger'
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
	// End:0x239
	if(__NFUN_130__(__NFUN_119__(OriginActor, none), OriginActor.__NFUN_303__('AWZombie')))
	{
		// End:0x1F1
		if(MyPawn.bHasViolentWeapon)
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
		else
		{
			GenSafeRangeMin();
			InterestPawn = FPSPawn(OriginActor);
			SetAttacker(InterestPawn);
			DangerPos = Attacker.Location;
			GotoStateSave('FleeFromAttacker');
			StateChange = 1;
		}
	}
	// End:0x2B8
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), CreatorPawn.__NFUN_303__('DogPawn')), P2MoCapPawn(Pawn).bDogFriend), __NFUN_119__(AnimalController(CreatorPawn.Controller), none)), __NFUN_119__(AnimalController(CreatorPawn.Controller).Attacker, MyPawn)))
	{
		return;
	}
	// End:0x467
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_114__(Attacker, CreatorPawn)), __NFUN_119__(AnimalPawn(CreatorPawn), none)))
	{
		// End:0x384
		if(__NFUN_132__(__NFUN_129__(dangerhere.default.bCreatorIsAttacker), FriendsWithAnimal(AnimalPawn(CreatorPawn))))
		{
			// End:0x37F
			if(__NFUN_130__(__NFUN_119__(InterestPawn, CreatorPawn), __NFUN_255__(__NFUN_284__(), 'ConfusedByDanger')))
			{
				InterestPawn = CreatorPawn;
				DangerPos = blipLoc;
				LastAttackerPos = DangerPos;
				SetNextState('WatchForViolence');
				// End:0x36C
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
			// End:0x420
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
				return;
			}
		}
		return;
	}
	// End:0x537
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), MyPawn.bPlayerIsFriend), CreatorPawn.bPlayer))
	{
		InterestPawn = CreatorPawn;
		DangerPos = blipLoc;
		LastAttackerPos = CreatorPawn.Location;
		SetNextState('WatchForViolence');
		// End:0x4E2
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		// End:0x512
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
	// End:0x623
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), __NFUN_132__(__NFUN_132__(__NFUN_114__(OriginActor, none), __NFUN_114__(OriginActor, CreatorPawn)), OriginActor.__NFUN_303__('AWZombie'))), ZombiePerimeterCheck(blipLoc)))
	{
		InterestPawn = CreatorPawn;
		DangerPos = blipLoc;
		LastAttackerPos = CreatorPawn.Location;
		SetNextState('WatchForViolence');
		// End:0x5CE
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		// End:0x5FE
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
	// End:0x995
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), __NFUN_129__(SameGang(CreatorPawn))), __NFUN_129__(__NFUN_130__(__NFUN_177__(MyPawn.Cajones, __NFUN_195__()), MyPawn.bHasViolentWeapon))))
	{
		DangerPos = blipLoc;
		Dir = __NFUN_216__(MyPawn.Location, DangerPos);
		Dir.Z = 0.0000000;
		CurrentDist = __NFUN_225__(Dir);
		GenSafeRangeMin();
		// End:0x749
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_114__(Attacker, CreatorPawn), __NFUN_130__(__NFUN_114__(InterestPawn, CreatorPawn), dangerhere.default.bCreatorIsAttacker)), __NFUN_119__(CreatorPawn, none)), __NFUN_548__(MyPawn.Location, CreatorPawn.Location)))
		{
			DangerPos = blipLoc;
			LastAttackerPos = DangerPos;
			GotoStateSave('FleeFromDanger');
			StateChange = 1;
			return;			
		}
		else
		{
			// End:0x992
			if(__NFUN_130__(__NFUN_129__(__NFUN_281__('ConfusedByDanger')), __NFUN_114__(Attacker, none)))
			{
				// End:0x7C9
				if(__NFUN_114__(dangerhere, Class'Postal2Game.PropBreakMarker'))
				{
					InterestPawn = CreatorPawn;
					DangerPos = blipLoc;
					LastAttackerPos = DangerPos;
					SetNextState('WatchForViolence');
					// End:0x7B1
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
					// End:0x83B
					if(__NFUN_258__(dangerhere, Class'Postal2Game.MeleeHitNothingMarker'))
					{
						// End:0x836
						if(__NFUN_114__(InterestPawn, none))
						{
							InterestPawn = CreatorPawn;
							DangerPos = blipLoc;
							LastAttackerPos = DangerPos;
							SetNextState('WatchForViolence');
							// End:0x823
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
						// End:0x8A0
						if(__NFUN_114__(dangerhere, Class'Postal2Game.ExplosionMarker'))
						{
							// End:0x892
							if(__NFUN_176__(CurrentDist, UseSafeRangeMin))
							{
								InterestPawn = CreatorPawn;
								DangerPos = blipLoc;
								LastAttackerPos = DangerPos;
								GotoStateSave('FleeFromDanger');
								StateChange = 1;
								return;								
							}
							else
							{
								SetNextState('WatchForViolence');
							}							
						}
						else
						{
							// End:0x95F
							if(__NFUN_129__(__NFUN_258__(dangerhere, Class'MoreGame.AuthorityOrderMarker')))
							{
								// End:0x92D
								if(__NFUN_130__(__NFUN_114__(InterestPawn, CreatorPawn), __NFUN_132__(__NFUN_129__(P2Pawn(CreatorPawn).bAuthorityFigure), __NFUN_130__(__NFUN_119__(PersonController(CreatorPawn.Controller), none), __NFUN_114__(PersonController(CreatorPawn.Controller).Attacker, MyPawn)))))
								{
									SetAttacker(InterestPawn);									
								}
								else
								{
									InterestPawn = CreatorPawn;
								}
								// End:0x951
								if(__NFUN_119__(InterestPawn, none))
								{
									SetNextState('WatchThreateningPawn');									
								}
								else
								{
									SetNextState('WatchForViolence');
								}								
							}
							else
							{
								SetNextState('WatchForViolence');
							}
						}
					}
				}
				// End:0x97D
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				GotoStateSave('ConfusedByDanger');
				StateChange = 1;
				return;
			}
		}		
	}
	else
	{
		// End:0xB3B
		if(__NFUN_130__(dangerhere.default.bCreatorIsAttacker, __NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_114__(CreatorPawn, Attacker))))
		{
			// End:0xA07
			if(SameGang(CreatorPawn))
			{
				// End:0xA04
				if(GainGangMemberKnowledge(PersonController(CreatorPawn.Controller)))
				{
					GotoStateSave('AssessAttacker');
					StateChange = 1;
					return;
				}				
			}
			else
			{
				// End:0xA59
				if(FriendIsEnemyTarget(P2Pawn(CreatorPawn)))
				{
					DangerPos = blipLoc;
					MakeMoreAlert();
					SetAttacker(CreatorPawn);
					LastAttackerPos = DangerPos;
					GotoStateSave('AssessAttacker');
					StateChange = 1;
					return;					
				}
				else
				{
					// End:0xB3B
					if(__NFUN_132__(__NFUN_254__(CreatorPawn.Region.Zone.Tag, MyPawn.Region.Zone.Tag), __NFUN_548__(MyPawn.Location, CreatorPawn.Location)))
					{
						DangerPos = blipLoc;
						MakeMoreAlert();
						// End:0xB15
						if(__NFUN_132__(CreatorPawn.bPlayer, MyPawn.bGunCrazy))
						{
							SetAttacker(CreatorPawn);
							LastAttackerPos = DangerPos;
							GotoStateSave('RecognizeAttacker');							
						}
						else
						{
							GenSafeRangeMin();
							InterestPawn = CreatorPawn;
							GotoStateSave('WatchThreateningPawn');
						}
						StateChange = 1;
						return;
					}
				}
			}
		}
	}
	// End:0xC62
	if(__NFUN_119__(CreatorPawn, none))
	{
		// End:0xBA1
		if(__NFUN_130__(__NFUN_130__(MyPawn.bGunCrazy, __NFUN_129__(SameGang(CreatorPawn))), MyPawn.bHasViolentWeapon))
		{
			SetAttacker(CreatorPawn);
			GotoStateSave('RecognizeAttacker');
			StateChange = 1;
			return;			
		}
		else
		{
			// End:0xC62
			if(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_114__(InterestPawn, none)))
			{
				// End:0xC62
				if(__NFUN_155__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
				{
					// End:0xC62
					if(__NFUN_129__(__NFUN_281__('ConfusedByDanger')))
					{
						// End:0xC05
						if(__NFUN_114__(InterestPawn, CreatorPawn))
						{
							SetAttacker(InterestPawn);							
						}
						else
						{
							InterestPawn = CreatorPawn;
						}
						// End:0xC29
						if(__NFUN_119__(InterestPawn, none))
						{
							SetNextState('WatchThreateningPawn');							
						}
						else
						{
							SetNextState('WatchForViolence');
						}
						GenSafeRangeMin();
						// End:0xC4D
						if(__NFUN_281__('LegMotionToTarget'))
						{
							bPreserveMotionValues = true;
						}
						GotoStateSave('ConfusedByDanger');
						StateChange = 1;
						return;
					}
				}
			}
		}
	}
	return;
	return;
}
