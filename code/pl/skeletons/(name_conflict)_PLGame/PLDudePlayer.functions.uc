// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.PLDudePlayer.AdjustAim

function AdjustAim()
	{
		local @NULL FiredAmmunition;

		// End:0x0F
		if(bBehindView)
		{
			return Rotation;
		}
		return super(PlayerController).AdjustAim(FiredAmmunition, projStart, aimerror);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.CalcBehindView

function CalcBehindView()
	{
		local @NULL CameraLocation;

		// End:0x83
		if(__NFUN_114__(ViewTarget, Pawn))
		{
			StartTrace = ViewTarget.Location;
			EndTrace = __NFUN_215__(StartTrace, Class'Postal2Extras.P2EMath'.static.GetOffset(CameraRotation, ThirdPersonCameraOffset));
			// End:0x75
			if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false), none))
			{
				CameraLocation = HitLocation;				
			}
			else
			{
				CameraLocation = EndTrace;
			}			
		}
		else
		{
			super(PlayerController).CalcBehindView(CameraLocation, CameraRotation, Dist);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.ClientToggleToHands

function ClientToggleToHands()
	{
		local bool bForce;

		// End:0x17
		if(__NFUN_129__(bUsingMountedWeapon))
		{
			super(DudePlayer).ClientToggleToHands(bForce);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.DudeAskForMoney

function DudeAskForMoney()
	{
		local @NULL AskPoint;

		// End:0x49
		if(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_132__(InterestPawn.__NFUN_281__('Dying'), __NFUN_129__(InterestPawn.Controller.__NFUN_281__('CheckToDonate')))))
		{
			InterestPawn = none;
		}
		// End:0x61
		if(__NFUN_132__(__NFUN_119__(InterestPawn, none), bDealingWithCashier))
		{
			return;
		}
		keepdist = __NFUN_171__(2.0000000, AskRadius);
		CheckP = FPSPawn(HitActor);
		// End:0xC3
		if(__NFUN_119__(CheckP, none))
		{
			// End:0xC3
			if(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_151__(CheckP.Health, 0)))
			{
				keepp = FPSPawn(HitActor);
			}
		}
		// End:0x1B3
		if(__NFUN_114__(keepp, none))
		{
			// End:0x1B2
			foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, AskRadius, AskPoint)
			{
				// End:0x1B1
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_151__(CheckP.Health, 0)), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_177__(__NFUN_219__(__NFUN_226__(__NFUN_216__(CheckP.Location, MyPawn.Location)), Vector(MyPawn.Rotation)), 0.2000000)))
				{
					CheckDist = __NFUN_225__(__NFUN_216__(CheckP.Location, AskPoint));
					// End:0x1B1
					if(__NFUN_177__(keepdist, CheckDist))
					{
						keepdist = CheckDist;
						keepp = CheckP;
					}
				}				
			}			
		}
		// End:0x39F
		if(__NFUN_119__(PhotoWeapon(Pawn.Weapon), none))
		{
			// End:0x1DD
			if(__NFUN_154__(useline, -2))
			{
				return;
			}
			switch(Pawn.Weapon.AmmoType.AmmoAmount)
			{
				// End:0x232
				case 1:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude1);
					// End:0x39C
					break;
				// End:0x266
				case 2:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude2);
					// End:0x39C
					break;
				// End:0x29A
				case 3:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude3);
					// End:0x39C
					break;
				// End:0x2CE
				case 4:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude4);
					// End:0x39C
					break;
				// End:0x302
				case 5:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude5);
					// End:0x39C
					break;
				// End:0x336
				case 6:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude6);
					// End:0x39C
					break;
				// End:0x36A
				case 7:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude7);
					// End:0x39C
					break;
				// End:0xFFFF
				default:
					SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude8);
					// End:0x39C
					break;
					break;
			}			
		}
		else
		{
			// End:0x3E2
			if(__NFUN_119__(keepp, none))
			{
				personc = PersonController(keepp.Controller);
				// End:0x3E2
				if(__NFUN_119__(personc, none))
				{
					useline = personc.DonatedBotherCount;
				}
			}
			switch(useline)
			{
				// End:0x3F3
				case -2:
					return;
				// End:0x3FB
				case -1:
				// End:0x476
				case 0:
					// End:0x447
					if(__NFUN_119__(CanWeapon(Pawn.Weapon), none))
					{
						SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Can1);						
					}
					else
					{
						SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition1);
					}
					// End:0x570
					break;
				// End:0x4F1
				case 1:
					// End:0x4C2
					if(__NFUN_119__(CanWeapon(Pawn.Weapon), none))
					{
						SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Can2);						
					}
					else
					{
						SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition2);
					}
					// End:0x570
					break;
				// End:0x56D
				case 2:
					// End:0x53E
					if(__NFUN_119__(CanWeapon(Pawn.Weapon), none))
					{
						SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Can3);						
					}
					else
					{
						SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition3);
					}
					// End:0x570
					break;
				// End:0xFFFF
				default:
					break;
			}
		}
		__NFUN_280__(__NFUN_174__(SayTime, 1.0000000), false);
		bStillTalking = true;
		// End:0x5AC
		if(__NFUN_119__(keepp, none))
		{
			lambc = LambController(keepp.Controller);
		}
		// End:0x5D3
		if(__NFUN_119__(lambc, none))
		{
			lambc.RespondToTalker(MyPawn, none, 1, StateChange);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.FlashMe

exec function FlashMe()
	{
		PLHud(myHUD).HitByFlashBang();
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.GetSellItemHints

function GetSellItemHints()
	{
		local string str1;

		// End:0x72
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_119__(InterestPawn.Controller, none)), __NFUN_119__(ReverseCashierController(InterestPawn.Controller), none)), __NFUN_114__(MoneyInv(MyPawn.SelectedItem), none)))
		{
			str1 = SellHint1;
			str2 = SellHint2;
			return true;			
		}
		else
		{
			return false;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.GrabMoneyPutInCan

function GrabMoneyPutInCan()
	{
		local int MoneyToGet;

		canweap = ClipboardWeapon(Pawn.Weapon);
		// End:0x3B
		if(__NFUN_119__(PhotoWeapon(canweap), none))
		{
			canweap.CauseAltFire();			
		}
		else
		{
			// End:0x69
			if(__NFUN_119__(canweap, none))
			{
				canweap.CauseAltFire();
				canweap.PendingMoney = MoneyToGet;
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.MadeDualWieldKill

function MadeDualWieldKill()
	{
		local @NULL Victim;

		// End:0x3B
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			GetEntryLevel().GetAchievementManager().UpdateStatInt(self, 'PLDualWieldKills', 1, true);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.NextWeapon

exec function NextWeapon()
	{
		// End:0x0E
		if(bUsingMountedWeapon)
		{
			return;			
		}
		else
		{
			super(DudePlayer).NextWeapon();
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.NotifyTakeHit

function NotifyTakeHit()
	{
		local @NULL instigatedBy;

		// End:0x24
		if(__NFUN_258__(DamageType, Class'BaseFX.FlashBangDamage'))
		{
			PLHud(myHUD).HitByFlashBang();
		}
		super(DudePlayer).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.PlayerWalking.PlayerMove

function PlayerMove()
	{
		local float DeltaTime;

		// End:0x7F
		if(__NFUN_130__(__NFUN_132__(__NFUN_114__(BucketWeapon(Pawn.Weapon), none), Pawn.Weapon.__NFUN_281__('Idle')), __NFUN_132__(__NFUN_114__(EnsmallenWeapon(Pawn.Weapon), none), __NFUN_129__(Pawn.Weapon.__NFUN_281__('Inject')))))
		{
			super.PlayerMove(DeltaTime);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.PrevWeapon

exec function PrevWeapon()
	{
		// End:0x0E
		if(bUsingMountedWeapon)
		{
			return;			
		}
		else
		{
			super(DudePlayer).PrevWeapon();
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.SaidCoreyLine

function SaidCoreyLine()
	{
		local float Duration;

		// End:0x36
		if(__NFUN_180__(DualWieldUseTime, float(0)))
		{
			AWDude(Pawn).HasHeadInjury = 1;
			P2HUD(myHUD).DoWalkHeadInjury();
		}
		__NFUN_280__(Duration, false);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.ScoredNutShot

function ScoredNutShot()
	{
		local @NULL Victim;

		// End:0x53
		if(__NFUN_119__(PLGameState(P2GameInfoSingle(Level.Game).TheGameState), none))
		{
			__NFUN_165__(PLGameState(P2GameInfoSingle(Level.Game).TheGameState).NutShots);
		}
		// End:0x8E
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			GetEntryLevel().GetAchievementManager().UpdateStatInt(self, 'PLNutshots', 1, true);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.ServerGetDown

function ServerGetDown()
	{
		local @NULL CheckP;

		// End:0x12
		if(__NFUN_114__(P2Pawn(Pawn), none))
		{
			return;
		}
		// End:0x2C
		if(__NFUN_114__(Level.Pauser, PlayerReplicationInfo))
		{
			return;
		}
		// End:0x400
		if(__NFUN_130__(__NFUN_129__(bStillTalking), __NFUN_119__(P2Pawn(Pawn).myDialog, none)))
		{
			// End:0x2A1
			if(__NFUN_132__(__NFUN_119__(PLHandsWeapon(Pawn.Weapon), none), __NFUN_154__(int(Pawn.Weapon.InventoryGroup), int(Class'PLInventory.PLHandsWeapon'.default.InventoryGroup))))
			{
				SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lDude_FuckYou), 0.5000000);
				__NFUN_280__(SayTime, false);
				bStillTalking = true;
				bShoutGetDown = 0;
				// End:0x16F
				if(__NFUN_119__(PLHandsWeapon(Pawn.Weapon), none))
				{
					// End:0x136
					if(__NFUN_178__(__NFUN_195__(), 0.0500000))
					{
						PLHandsWeapon(Pawn.Weapon).PlayAltFiring();						
					}
					else
					{
						PLHandsWeapon(Pawn.Weapon).PlayFiring();
					}
					Pawn.Weapon.__NFUN_113__('ClientFiring');					
				}
				else
				{
					// End:0x1F7
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PLPostalDude(Pawn), none), __NFUN_129__(P2Weapon(Pawn.Weapon).bHideFoot)), __NFUN_119__(PLPostalDude(Pawn).LeftHandBird, none)), __NFUN_114__(BucketWeapon(Pawn.Weapon), none)))
					{
						PLPostalDude(Pawn).LeftHandBird.__NFUN_113__('NormalFire');
					}
				}
				MyPawn.PlayTellOffAnim();
				peoplecount = 0;
				// End:0x29D
				foreach __NFUN_310__(Class'FPSGame.FPSPawn', CheckP, 1800.0000000, Pawn.Location)
				{
					// End:0x29C
					if(__NFUN_130__(__NFUN_119__(CheckP, Pawn), __NFUN_119__(LambController(CheckP.Controller), none)))
					{
						StateChange = 0;
						LambController(CheckP.Controller).RespondToTalker(MyPawn, P2Pawn(Enemy), 3, StateChange);
						__NFUN_165__(peoplecount);
					}					
				}								
			}
			else
			{
				// End:0x312
				if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
				{
					SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lGetDown), 0.5000000);					
				}
				else
				{
					SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lGetDownMP), 0.5000000);
				}
				__NFUN_280__(SayTime, false);
				bStillTalking = true;
				bShoutGetDown = 0;
				peoplecount = 0;
				// End:0x3FF
				foreach __NFUN_310__(Class'FPSGame.FPSPawn', CheckP, 1800.0000000, Pawn.Location)
				{
					// End:0x3FE
					if(__NFUN_130__(__NFUN_119__(CheckP, Pawn), __NFUN_119__(LambController(CheckP.Controller), none)))
					{
						StateChange = 0;
						LambController(CheckP.Controller).RespondToTalker(MyPawn, P2Pawn(Enemy), 0, StateChange);
						__NFUN_165__(peoplecount);
					}					
				}				
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.ShouldUseCure

function ShouldUseCure()
	{
		SayTime = MyPawn.Say(MyPawn.myDialog.lDude_ShouldUseCure);
		SwitchToThisWeapon(int(Class'PLInventory.EnsmallenWeapon'.default.InventoryGroup), int(Class'PLInventory.EnsmallenWeapon'.default.GroupOffset));
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.SwitchWeapon

exec function SwitchWeapon()
	{
		local byte f;

		// End:0x0E
		if(bUsingMountedWeapon)
		{
			return;			
		}
		else
		{
			super(DudePlayer).SwitchWeapon(f);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.Timer

event Timer()
	{
		super(P2Player).Timer();
		// End:0x4E
		if(__NFUN_130__(__NFUN_180__(DualWieldUseTime, float(0)), __NFUN_119__(PLHud(myHUD), none)))
		{
			AWDude(Pawn).HasHeadInjury = 0;
			P2HUD(myHUD).StopHeadInjury();
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.TravelPostAccept

event TravelPostAccept()
	{
		super(AWDudePlayer).TravelPostAccept();
		// End:0x4E
		if(PLGameState(P2GameInfoSingle(Level.Game).TheGameState).bFunzerking)
		{
			RestoreCheat("FunzerkingKicksAss");
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLDudePlayer.UseZipper

exec function UseZipper()
	{
		local float f;

		// End:0x16
		if(__NFUN_129__(bUsingMountedWeapon))
		{
			super(DudePlayer).UseZipper(f);
		}
		return;
	}
