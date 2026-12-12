Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.AuthorityActOnPawnLooks'
function AuthorityActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0x14
	if(MyPawn.bIgnoresSenses)
	{
		return;
	}
	// End:0x107
	if(LookAtMe.__NFUN_303__('AWZombie'))
	{
		// End:0xC4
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
	// End:0x168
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
	// End:0x22D
	if(__NFUN_119__(AnimalPawn(LookAtMe), none))
	{
		// End:0x22B
		if(AnimalPawn(LookAtMe).bDangerous)
		{
			// End:0x1E8
			if(MyPawn.bHasViolentWeapon)
			{
				MyPawn.DropBoltons(MyPawn.Velocity);
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				SaveAttackerData(LookAtMe);
				GotoStateSave('RecognizeAttacker');				
			}
			else
			{
				GenSafeRangeMin();
				InterestPawn = LookAtMe;
				SetAttacker(InterestPawn);
				DangerPos = Attacker.Location;
				GotoStateSave('FleeFromAttacker');
			}
			StateChange = 1;
		}
		return;
	}
	// End:0x23D
	if(FriendWithMe(LookAtMe))
	{
		return;
	}
	CheckForIntruder(LookAtMe, StateChange);
	// End:0x25C
	if(__NFUN_154__(int(StateChange), 1))
	{
		return;
	}
	// End:0x26C
	if(DudeDressedAsCop(LookAtMe))
	{
		return;
	}
	// End:0x311
	if(LookAtMe.bPlayer)
	{
		// End:0x292
		if(MyPawn.bPlayerIsFriend)
		{
			return;
		}
		checkg = P2GameInfoSingle(Level.Game);
		// End:0x311
		if(__NFUN_132__(__NFUN_130__(MyPawn.bHasRadio, __NFUN_177__(checkg.TheGameState.CopsWantPlayer(), float(0))), checkg.TheGameState.bArrestPlayerInJail))
		{
			StartWithSuspect(LookAtMe);
			StateChange = 1;
			return;
		}
	}
	p2weap = P2Weapon(LookAtMe.Weapon);
	// End:0x692
	if(__NFUN_130__(__NFUN_119__(p2weap, none), WeaponTurnedToUs(LookAtMe, MyPawn)))
	{
		Dir = __NFUN_216__(LookAtMe.Location, MyPawn.Location);
		Dist = __NFUN_225__(Dir);
		// End:0x64F
		if(__NFUN_176__(Dist, p2weap.RecognitionDist))
		{
			// End:0x403
			if(__NFUN_130__(__NFUN_119__(P2Weapon(LookAtMe.Weapon), none), P2Weapon(LookAtMe.Weapon).bWeaponIsGross))
			{
				// End:0x400
				if(MyPawn.bHasViolentWeapon)
				{
					InterestPawn = LookAtMe;
					GotoStateSave('WatchGuyWithCowhead');
					StateChange = 1;
					return;
				}				
			}
			else
			{
				// End:0x451
				if(__NFUN_119__(GasCanWeapon(LookAtMe.Weapon), none))
				{
					// End:0x44E
					if(MyPawn.bHasViolentWeapon)
					{
						InterestPawn = LookAtMe;
						GotoStateSave('WatchGuyWithGasCan');
						StateChange = 1;
						return;
					}					
				}
				else
				{
					// End:0x4ED
					if(LookAtMe.HasPantsDown())
					{
						checkg = P2GameInfoSingle(Level.Game);
						// End:0x4EA
						if(__NFUN_130__(MyPawn.bHasViolentWeapon, __NFUN_132__(__NFUN_129__(checkg.TheGameState.bPlayerInCell), checkg.TheGameState.bArrestPlayerInJail)))
						{
							InterestPawn = LookAtMe;
							GotoStateSave('HandleGuyWithPantsDown');
							StateChange = 1;
							return;
						}						
					}
					else
					{
						// End:0x5A3
						if(ConcernedAboutWeapon(p2weap))
						{
							// End:0x583
							if(__NFUN_130__(__NFUN_153__(int(p2weap.ViolenceRank), p2weap.3), __NFUN_129__(ZombiePerimeterCheck(LookAtMe.Location))))
							{
								// End:0x555
								if(__NFUN_129__(MyPawn.bHasViolentWeapon))
								{
									bRunAway = true;									
								}
								else
								{
									SetAttacker(LookAtMe);
									InterestPawn = LookAtMe;
									GotoStateSave('HandleGuyWithBigGun');
									StateChange = 1;
									return;
								}								
							}
							else
							{
								InterestPawn = LookAtMe;
								GotoStateSave('HandleGuyWithSmallGun');
								StateChange = 1;
								return;
							}
						}
					}
				}
			}
			// End:0x64C
			if(bRunAway)
			{
				SetAttacker(LookAtMe);
				DangerPos = LookAtMe.Location;
				Dir = __NFUN_216__(MyPawn.Location, DangerPos);
				Dir.Z = 0.0000000;
				CurrentDist = __NFUN_225__(Dir);
				UseSafeRangeMin = __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin));
				GotoStateSave('FleeFromAttacker');
				StateChange = 1;
				return;
			}			
		}
		else
		{
			// End:0x692
			if(__NFUN_130__(__NFUN_176__(Dist, __NFUN_171__(float(2), p2weap.RecognitionDist)), ConcernedAboutWeapon(p2weap)))
			{
				TryToSeeWeapon(LookAtMe);
				StateChange = 1;
				return;
			}
		}
	}
	bIsGimp = PersonDressedAsGimp(LookAtMe);
	// End:0x71D
	if(__NFUN_132__(__NFUN_177__(MyPawn.Talkative, __NFUN_195__()), bIsGimp))
	{
		// End:0x71D
		if(__NFUN_132__(__NFUN_114__(p2weap, none), __NFUN_130__(__NFUN_129__(ConcernedAboutWeapon(p2weap)), __NFUN_129__(LookAtMe.HasPantsDown()))))
		{
			TryToGreetPasserby(LookAtMe, bIsGimp, false, StateChange);
			// End:0x71D
			if(__NFUN_154__(int(StateChange), 1))
			{
				return;
			}
		}
	}
	// End:0x73A
	if(LookAtMe.bPlayer)
	{
		HandlePlayerSightReaction(LookAtMe);
	}
	return;
	return;
}
