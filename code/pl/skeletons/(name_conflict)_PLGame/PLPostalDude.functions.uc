// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.PLPostalDude.AddDefaultInventory

function AddDefaultInventory()
	{
		// End:0x72
		if(__NFUN_129__(bGotDefaultInventory))
		{
			LeftHandBird = HandsWeapon(CreateInventoryByClass(LeftHandBirdClass));
			// End:0x6C
			if(__NFUN_119__(LeftHandBird, none))
			{
				LeftHandBird.__NFUN_113__('Idle');
				LeftHandBird.bJustMade = false;
				// End:0x6C
				if(__NFUN_119__(Controller, none))
				{
					Controller.NotifyAddInventory(LeftHandBird);
				}
			}
			super(AWPerson).AddDefaultInventory();
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLPostalDude.DudeCheckHeadSkin

function DudeCheckHeadSkin()
	{
		// End:0x3B
		if(__NFUN_129__(PLGameInfo(Level.Game).DudeShouldBeBandaged()))
		{
			myHead.Skins[1] = PreInjuryHeadSkin;			
		}
		else
		{
			myHead.Skins[1] = PostInjuryHeadSkin;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLPostalDude.GrenadeSuicide

function GrenadeSuicide()
	{
		local @NULL Killer;

		checkcoords = GetBoneCoords('MALE01 neck');
		exploc = checkcoords.Origin;
		__NFUN_224__(exploc, __NFUN_212__(checkcoords.YAxis, float(10)));
		Notify_RemoveGrenadeHead();
		// End:0x8A
		if(P2GameInfoSingle(Level.Game).VerifySeqTime())
		{
			Exp = __NFUN_278__(Class'AWPStuff.MiniNukeHeadExplosion', self,, exploc);
			Exp.ShakeCamera(3000.0000000);			
		}
		else
		{
			Exp = __NFUN_278__(Class'FX.GrenadeHeadExplosion', self,, exploc);
			Exp.ShakeCamera(300.0000000);
		}
		// End:0xDD
		if(Class'Postal2Game.P2Player'.static.BloodMode())
		{
			ExplodeHead(exploc, vect(0.0000000, 0.0000000, 0.0000000));
		}
		Health = 0;
		Died(Killer, Class'Engine.Suicided', Location);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLPostalDude.Notify_SpawnGrenadeHand

function Notify_SpawnGrenadeHand()
	{
		super(AWDude).Notify_SpawnGrenadeHand();
		// End:0x49
		if(__NFUN_130__(__NFUN_119__(usegrenade, none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
		{
			usegrenade.Skins[0] = GrenadeSuicideEnhanced;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLPostalDude.Notify_SpawnGrenadeHead

function Notify_SpawnGrenadeHead()
	{
		super(AWDude).Notify_SpawnGrenadeHead();
		// End:0x49
		if(__NFUN_130__(__NFUN_119__(usegrenade, none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
		{
			usegrenade.Skins[0] = GrenadeSuicideEnhanced;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLPostalDude.SwitchToNewMesh

function SwitchToNewMesh()
	{
		local @NULL NewMesh;

		SetMyMesh(NewMesh, NewCoreMesh, true);
		SetMySkin(NewSkin);
		LinkAnims();
		PlayWaiting();
		// End:0x78
		if(__NFUN_130__(__NFUN_114__(NewHeadMesh, Class'Inventory.DudeClothesInv'.default.HeadMesh), __NFUN_114__(NewHeadSkin, Class'Inventory.DudeClothesInv'.default.HeadSkin)))
		{
			NewHeadMesh = ExpectedHeadMesh;
			NewHeadSkin = PreInjuryHeadSkin;
			bSwappedFromOldDude = true;
		}
		myHead.LinkMesh(NewHeadMesh, true);
		// End:0xCA
		if(__NFUN_130__(__NFUN_119__(AWDudeHead(myHead), none), __NFUN_114__(NewHeadMesh, ExpectedHeadMesh)))
		{
			AWDudeHead(myHead).SetMainSkin(NewHeadSkin);			
		}
		else
		{
			myHead.Skins[0] = NewHeadSkin;
		}
		return;
	}
