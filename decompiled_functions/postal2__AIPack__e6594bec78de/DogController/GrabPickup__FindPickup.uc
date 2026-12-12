Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.GrabPickup.FindPickup'
function FindPickup()
{
	local bool PickItUp;

	Dist = 65536.0000000;
	keepdist = Dist;
	// End:0x115
	foreach __NFUN_321__(Class'Engine.Actor', CheckP, __NFUN_174__(70.0000000, MyPawn.CollisionRadius), MyPawn.Location)
	{
		// End:0x69
		if(__NFUN_114__(CheckP, PreviousActor))
		{
			UseP = CheckP;
			// End:0x115
			break;
			// End:0x114
			continue;
		}
		// End:0x114
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_119__(P2PowerupPickup(CheckP), none), __NFUN_119__(P2WeaponPickup(CheckP), none)), __NFUN_119__(BodyPart(CheckP), none)), __NFUN_129__(CheckP.bStatic)), __NFUN_129__(CheckP.bHidden)))
		{
			Dist = __NFUN_225__(__NFUN_216__(CheckP.Location, MyPawn.Location));
			// End:0x114
			if(__NFUN_176__(Dist, keepdist))
			{
				keepdist = Dist;
				UseP = CheckP;
			}
		}		
	}	
	// End:0x507
	if(__NFUN_119__(UseP, none))
	{
		Focus = UseP;
		// End:0x504
		if(PickItUp)
		{
			HookHero(ProspectiveHero, Worked);
			// End:0x1B6
			if(__NFUN_154__(int(Worked), 1))
			{
				// End:0x1B6
				if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
				{
					__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.DogsTrained);
				}
			}
			// End:0x21B
			if(__NFUN_130__(__NFUN_119__(P2PowerupPickup(Focus), none), P2PowerupPickup(Focus).bEdible))
			{
				AteFood();
				FocalPoint = Focus.Location;
				Focus.__NFUN_279__();
				Focus = none;
				__NFUN_113__('GrabPickup', 'AtePickup');				
			}
			else
			{
				PlayedCatch();
				// End:0x2A8
				if(__NFUN_130__(Focus.__NFUN_303__('Head'), __NFUN_119__(PlayerController(Hero.Controller), none)))
				{
					// End:0x2A8
					if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
					{
						PlayerController(Hero.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Hero.Controller), 'HeadFetch');
					}
				}
				MyBone = __NFUN_278__(Class'FPSGame.AnimNotifyActor', MyPawn);
				// End:0x387
				if(__NFUN_119__(Focus.Mesh, none))
				{
					MyBone.SetDrawType(2);
					MyBone.LinkMesh(Focus.Mesh);
					// End:0x384
					if(__NFUN_151__(Focus.Skins.Length, 0))
					{
						MyBone.Skins.Insert(0, Focus.Skins.Length);
						i = 0;
						J0x338:

						// End:0x384 [Loop If]
						if(__NFUN_150__(i, Focus.Skins.Length))
						{
							MyBone.Skins[i] = Focus.Skins[i];
							__NFUN_165__(i);
							// [Loop Continue]
							goto J0x338;
						}
					}					
				}
				else
				{
					MyBone.SetStaticMesh(Focus.StaticMesh);
					// End:0x42B
					if(__NFUN_151__(Focus.Skins.Length, 0))
					{
						MyBone.Skins.Insert(0, Focus.Skins.Length);
						i = 0;
						J0x3DF:

						// End:0x42B [Loop If]
						if(__NFUN_150__(i, Focus.Skins.Length))
						{
							MyBone.Skins[i] = Focus.Skins[i];
							__NFUN_165__(i);
							// [Loop Continue]
							goto J0x3DF;
						}
					}
				}
				MyPawn.AttachToBone(MyBone, MouthBone);
				rel.Pitch = 16000;
				MyBone.SetRelativeRotation(rel);
				PreviousActor = Focus;
				// End:0x49A
				if(__NFUN_119__(PeoplePart(PreviousActor), none))
				{
					PreviousActor.SetDrawScale(0.0010000);					
				}
				else
				{
					PreviousActor.bHidden = true;
				}
				PreviousActor.__NFUN_113__('None');
				PreviousActor.bBlockZeroExtentTraces = false;
				PreviousActor.bBlockNonZeroExtentTraces = false;
				PreviousActor.bCollideWorld = false;
				PreviousActor.__NFUN_262__(false, false, false);
				Focus = none;
			}
		}		
	}
	else
	{
		__NFUN_113__('Thinking');
	}
	return;
}
