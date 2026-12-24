// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.PLCheatManager.AmazingAquaCura

exec function AmazingAquaCura()
	{
		local @NULL invadd;

		// End:0x1F
		if(__NFUN_129__(RecordCheater("AmazingAquaCura", true)))
		{
			return;
		}
		invadd = P2Player(Outer).MyPawn.CreateInventory("PLInventory.WaterBottleInv");
		ppinv = P2PowerupInv(invadd);
		// End:0x8A
		if(__NFUN_119__(ppinv, none))
		{
			ppinv.AddAmount(19);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.AndN

exec function AndN()
	{
		local Class PawnClass;

		// End:0x14
		if(__NFUN_129__(RecordCheater("AndN", false)))
		{
			return;
		}
		Outer.ClientMessage("Commencing patriarchial oppression--please wait.");
		PawnClass = Class<P2Pawn>(DynamicLoadObject("PLPawns.Milo", Class'Core.Class'));
		DudePlayer(Outer).ConvertNonImportants(PawnClass);
		DudePlayer(Outer).MyPawn.__NFUN_264__(MiloTalking);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.BadBooks

exec function BadBooks()
	{
		local Class PawnClass;

		// End:0x18
		if(__NFUN_129__(RecordCheater("BadBooks", false)))
		{
			return;
		}
		Outer.ClientMessage("Shelving your bystanders--please wait.");
		PawnClass = Class<P2Pawn>(DynamicLoadObject("PLPawns.ThatFuckingBookcase", Class'Core.Class'));
		DudePlayer(Outer).ConvertNonImportants(PawnClass);
		DudePlayer(Outer).MyPawn.__NFUN_264__(BooksTalking);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.BeastLove

exec function BeastLove()
	{
		local Class aClass;

		// End:0x19
		if(__NFUN_129__(RecordCheater("BeastLove", true)))
		{
			return;
		}
		aClass = Class<MutantDoghousePawn>(DynamicLoadObject("PLPawns.MutantDoghousePawn", Class'Core.Class'));
		DogP = Outer.__NFUN_278__(aClass,,, Outer.Pawn.Location, Outer.Pawn.Rotation);
		DogP.Skins[0] = MutantSkins[__NFUN_167__(MutantSkins.Length)];
		AddController(DogP);
		DogC = AWPDoghouseController(DogP.Controller);
		DogC.HookHero(FPSPawn(Outer.Pawn));
		DogC.ChangeHeroLove(DogC.130, 0);
		DogC.GoToHero();
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.BullHonkey

exec function BullHonkey()
	{
		local @NULL invadd;

		// End:0x1A
		if(__NFUN_129__(RecordCheater("BullHonkey", true)))
		{
			return;
		}
		invadd = P2Player(Outer).MyPawn.CreateInventory("PLInventory.DualWieldInv");
		ppinv = P2PowerupInv(invadd);
		// End:0x83
		if(__NFUN_119__(ppinv, none))
		{
			ppinv.AddAmount(19);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.CoverMyAss

exec function CoverMyAss()
	{
		local @NULL partweap;

		// End:0x1A
		if(__NFUN_129__(RecordCheater("CoverMyAss", false)))
		{
			return;
		}
		partweap = PartnerRadioWeapon(P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'PLPawns.PartnerRadioWeapon', bCreatedNow));
		// End:0x91
		if(__NFUN_132__(__NFUN_114__(partweap, none), __NFUN_154__(int(bCreatedNow), 0)))
		{
			DudePlayer(Outer).MyPawn.__NFUN_264__(WrongItemSound[__NFUN_167__(WrongItemSound.Length)]);			
		}
		else
		{
			P2Player(Outer).CommentOnCheating();
			i = 0;
			J0xAC:

			// End:0xDD [Loop If]
			if(__NFUN_150__(i, PossiblePartners.Length))
			{
				__NFUN_184__(MaxWeight, PossiblePartners[i].Weight);
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xAC;
			}
			Seed = __NFUN_171__(__NFUN_195__(), MaxWeight);
			i = 0;
			J0xF3:

			// End:0x155 [Loop If]
			if(__NFUN_150__(i, PossiblePartners.Length))
			{
				__NFUN_185__(MaxWeight, PossiblePartners[i].Weight);
				// End:0x14B
				if(__NFUN_179__(Seed, MaxWeight))
				{
					partweap.PartnerClass = PossiblePartners[i].PawnClass;
					// [Explicit Break]
					goto J0x155;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xF3;
			}
		}
		J0x155:

		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.DudesBestFriend

exec function DudesBestFriend()
	{
		local Class aClass;

		// End:0x1F
		if(__NFUN_129__(RecordCheater("DudesBestFriend", true)))
		{
			return;
		}
		aClass = Class<DogPawn>(DynamicLoadObject("PLPawns.PLSuperChamp", Class'Core.Class'));
		DogP = Outer.__NFUN_278__(aClass,,, Outer.Pawn.Location, Outer.Pawn.Rotation);
		AddController(DogP);
		DogC = DogController(DogP.Controller);
		DogC.HookHero(FPSPawn(Outer.Pawn));
		DogC.ChangeHeroLove(DogC.130, 0);
		DogC.GoToHero();
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.FunzerkingKicksAss

exec function FunzerkingKicksAss()
	{
		local @NULL Weap;

		// End:0x22
		if(__NFUN_129__(RecordCheater("FunzerkingKicksAss", true)))
		{
			return;
		}
		P2Player(Outer).bCheatDualWield = __NFUN_129__(P2Player(Outer).bCheatDualWield);
		PLGameState(P2GameInfoSingle(Outer.Level.Game).TheGameState).bFunzerking = P2Player(Outer).bCheatDualWield;
		Weap = P2DualWieldWeapon(Outer.Pawn.Weapon);
		// End:0x134
		if(__NFUN_119__(Weap, none))
		{
			bShouldDualWield = __NFUN_132__(P2Player(Outer).bCheatDualWield, __NFUN_177__(P2Player(Outer).DualWieldUseTime, float(0)));
			Weap.SetupDualWielding();
			// End:0x134
			if(__NFUN_243__(bShouldDualWield, Weap.bDualWielding))
			{
				Weap.__NFUN_113__('ToggleDualWielding');
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.GunForAnts

exec function GunForAnts()
	{
		local @NULL thisinv;

		// End:0x1A
		if(__NFUN_129__(RecordCheater("GunForAnts", true)))
		{
			return;
		}
		thisinv = P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'PLInventory.EnsmallenWeaponCheat');
		// End:0x164
		if(__NFUN_119__(thisinv, none))
		{
			Outer.Pawn.PendingWeapon = Weapon(thisinv);
			P2Weapon(Outer.Pawn.PendingWeapon).SetReadyForUse(true);
			// End:0xF1
			if(__NFUN_132__(__NFUN_114__(Outer.Pawn.Weapon, none), Outer.Pawn.Weapon.bDeleteMe))
			{
				Outer.Pawn.ChangedWeapon();
			}
			// End:0x164
			if(__NFUN_130__(__NFUN_119__(Outer.Pawn.Weapon, Outer.Pawn.PendingWeapon), __NFUN_119__(Outer.Pawn.PendingWeapon, none)))
			{
				Outer.Pawn.Weapon.PutDown();
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.IAmTheLaw

exec function IAmTheLaw()
	{
		local @NULL invadd;

		// End:0x19
		if(__NFUN_129__(RecordCheater("IAmTheLaw", true)))
		{
			return;
		}
		invadd = P2Pawn(Outer.Pawn).CreateInventory("PLInventory.LawmanClothesInv");
		P2Player(Outer).CommentOnCheating();
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.KarmaGun

exec function KarmaGun()
	{
		local @NULL thisinv;

		// End:0x18
		if(__NFUN_129__(RecordCheater("KarmaGun", true)))
		{
			return;
		}
		thisinv = P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'Postal2Extras.P2EHandsWeapon');
		// End:0x162
		if(__NFUN_119__(thisinv, none))
		{
			Outer.Pawn.PendingWeapon = Weapon(thisinv);
			P2Weapon(Outer.Pawn.PendingWeapon).SetReadyForUse(true);
			// End:0xEF
			if(__NFUN_132__(__NFUN_114__(Outer.Pawn.Weapon, none), Outer.Pawn.Weapon.bDeleteMe))
			{
				Outer.Pawn.ChangedWeapon();
			}
			// End:0x162
			if(__NFUN_130__(__NFUN_119__(Outer.Pawn.Weapon, Outer.Pawn.PendingWeapon), __NFUN_119__(Outer.Pawn.PendingWeapon, none)))
			{
				Outer.Pawn.Weapon.PutDown();
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.Osama

exec function Osama()
	{
		// End:0x15
		if(__NFUN_129__(RecordCheater("Osama", false)))
		{
			return;
		}
		Outer.ClientMessage("Fanaticizing your bystanders--please wait.");
		DudePlayer(Outer).ConvertNonImportants(Class'PLPawns.PLFanatics',,, true,, true);
		DudePlayer(Outer).ConvertNonImportants(Class'PLPawns.PLKumquat',,, true, true);
		DudePlayer(Outer).MyPawn.__NFUN_264__(FanaticsTalking);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.PLWeapons

exec function PLWeapons()
	{
		local @NULL thisinv;

		// End:0x19
		if(__NFUN_129__(RecordCheater("PLWeapons", true)))
		{
			return;
		}
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.BeanBagWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.FGrenadeWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.LeverActionShotgunWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.RevolverWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.WeedWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PL_DildoWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PLSwordWeapon");
		thisinv = P2Pawn(Outer.Pawn).Inventory;
		J0x1CE:

		// End:0x216 [Loop If]
		if(__NFUN_119__(thisinv, none))
		{
			// End:0x1FF
			if(__NFUN_119__(P2Weapon(thisinv), none))
			{
				P2Weapon(thisinv).bJustMade = false;
			}
			thisinv = thisinv.Inventory;
			// [Loop Continue]
			goto J0x1CE;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.PackNHeat

exec function PackNHeat()
	{
		local @NULL thisinv;

		// End:0x19
		if(__NFUN_129__(RecordCheater("PackNHeat", true)))
		{
			return;
		}
		P2Pawn(Outer.Pawn).CreateInventory("AWInventory.MacheteWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("AWInventory.SledgeWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("AWInventory.ScytheWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.BatonWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.ShovelWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.ShockerWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.PistolWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.ShotgunWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.MachinegunWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.GasCanWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.CowHeadWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.GrenadeWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.ScissorsWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.MolotovWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.RifleWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.LauncherWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.NapalmWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.BaseballBatWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.DustersWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.FlameWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.ShearsWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.AxeWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BaliWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.DynamiteWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GSelectWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GrenadeLauncherWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.MP5Weapon");
		// End:0x606
		if(P2Player(Outer).bPlegg)
		{
			P2Pawn(Outer.Pawn).CreateInventory("Inventory.PlagueWeapon");
		}
		// End:0x657
		if(P2Player(Outer).bFlubber)
		{
			P2Pawn(Outer.Pawn).CreateInventory("Inventory.BoxLauncherWeapon");
		}
		// End:0x6A6
		if(P2Player(Outer).bOldskool)
		{
			P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BetaShotgunWeapon");
		}
		// End:0x6F4
		if(P2Player(Outer).bNuts)
		{
			P2Pawn(Outer.Pawn).CreateInventory("Inventory.MrDKNadeWeapon");
		}
		// End:0x73F
		if(P2Player(Outer).bProtest)
		{
			P2Pawn(Outer.Pawn).CreateInventory("P2R.ProtestSignWeapon");
		}
		// End:0x788
		if(P2Player(Outer).bRads)
		{
			P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.NukeWeapon");
		}
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.BeanBagWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.FGrenadeWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.LeverActionShotgunWeapon");
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.RevolverWeapon");
		// End:0x8C1
		if(PLPlayer(Outer).bWeed)
		{
			P2Pawn(Outer.Pawn).CreateInventory("PLInventory.WeedWeapon");
		}
		// End:0x911
		if(PLPlayer(Outer).bDong)
		{
			P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PL_DildoWeapon");
		}
		// End:0x960
		if(PLPlayer(Outer).bSord)
		{
			P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PLSwordWeapon");
		}
		thisinv = P2Pawn(Outer.Pawn).Inventory;
		J0x982:

		// End:0x9CA [Loop If]
		if(__NFUN_119__(thisinv, none))
		{
			// End:0x9B3
			if(__NFUN_119__(P2Weapon(thisinv), none))
			{
				P2Weapon(thisinv).bJustMade = false;
			}
			thisinv = thisinv.Inventory;
			// [Loop Continue]
			goto J0x982;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.RestoreCheat

exec function RestoreCheat()
	{
		local string CheatToRestore;

		super.RestoreCheat(CheatToRestore);
		// End:0x41
		if(__NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.DidPlayerCheat()))
		{
			return;
		}
		// End:0xD5
		if(__NFUN_122__(CheatToRestore, "FunzerkingKicksAss"))
		{
			P2Player(Outer).bCheatDualWield = true;
			Weap = P2DualWieldWeapon(Outer.Pawn.Weapon);
			// End:0xD5
			if(__NFUN_119__(Weap, none))
			{
				Weap.SetupDualWielding();
				// End:0xD5
				if(__NFUN_129__(Weap.bDualWielding))
				{
					Weap.__NFUN_113__('ToggleDualWielding');
				}
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.Robolution

exec function Robolution()
	{
		local Class PawnClass;

		// End:0x1A
		if(__NFUN_129__(RecordCheater("Robolution", false)))
		{
			return;
		}
		Outer.ClientMessage("Commencing robot uprising--please wait.");
		PawnClass = Class<P2Pawn>(DynamicLoadObject("PLPawns.VendACurePawn", Class'Core.Class'));
		DudePlayer(Outer).ConvertNonImportants(PawnClass);
		// End:0xC3
		foreach Outer.__NFUN_313__(Class'PLPawns.VendACurePawn', piss)
		{
			piss.bRiotMode = true;			
		}		
		DudePlayer(Outer).MyPawn.__NFUN_264__(PisstrapTalking);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLCheatManager.hammertime

exec function hammertime()
	{
		local @NULL thisinv;

		// End:0x1A
		if(__NFUN_129__(RecordCheater("HammerTime", true)))
		{
			return;
		}
		thisinv = P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'PLInventory.HammerWeapon');
		// End:0x164
		if(__NFUN_119__(thisinv, none))
		{
			Outer.Pawn.PendingWeapon = Weapon(thisinv);
			P2Weapon(Outer.Pawn.PendingWeapon).SetReadyForUse(true);
			// End:0xF1
			if(__NFUN_132__(__NFUN_114__(Outer.Pawn.Weapon, none), Outer.Pawn.Weapon.bDeleteMe))
			{
				Outer.Pawn.ChangedWeapon();
			}
			// End:0x164
			if(__NFUN_130__(__NFUN_119__(Outer.Pawn.Weapon, Outer.Pawn.PendingWeapon), __NFUN_119__(Outer.Pawn.PendingWeapon, none)))
			{
				Outer.Pawn.Weapon.PutDown();
			}
		}
		return;
	}
