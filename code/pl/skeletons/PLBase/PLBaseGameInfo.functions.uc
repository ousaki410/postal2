// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLBase.u

// obj decompile PLBase.PLBaseGameInfo.EndOfGame

function EndOfGame()
{
	local @NULL Player;

	P2RootWindow(Player.Player.InteractionMaster.BaseMenu).EndingGame();
	bShowStatsDuringLoad = true;
	SendPlayerTo(Player, MainMenuURL);
	return;
}

// obj decompile PLBase.PLBaseGameInfo.MonkeyDied

function MonkeyDied()
{
	local @NULL monkey;

	__NFUN_165__(PLBaseGameState(TheGameState).MonkeysLost);
	return;
}

// obj decompile PLBase.PLBaseGameInfo.MonkeySurvived

function MonkeySurvived()
{
	local @NULL monkey;

	__NFUN_165__(PLBaseGameState(TheGameState).MonkeysSurvived);
	// End:0x77
	if(__NFUN_153__(PLBaseGameState(TheGameState).MonkeysSurvived, 6))
	{
		Achiever = GetPlayer();
		// End:0x77
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			Achiever.GetEntryLevel().EvaluateAchievement(Achiever, 'PLMonkeysSurvived');
		}
	}
	return;
}

// obj decompile PLBase.PLBaseGameInfo.PostTravel

event PostTravel()
{
	local @NULL PlayerPawn;

	super.PostTravel(PlayerPawn);
	// End:0xEE
	if(InNightmareMode())
	{
		// End:0xC7
		if(__NFUN_129__(InVeteranMode()))
		{
			invadd = PlayerPawn.CreateInventoryByClass(Class'Inventory.RadarInv');
			ppinv = P2PowerupInv(invadd);
			// End:0x84
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_176__(ppinv.Amount, float(2000))))
			{
				ppinv.SetAmount(2000);
			}
			// End:0xC7
			if(__NFUN_130__(__NFUN_119__(ppinv, none), __NFUN_129__(ppinv.__NFUN_281__('Operating'))))
			{
				ppinv.bDisplayAmount = false;
				ppinv.Activate();
			}
		}
		// End:0xEE
		if(InVeteranMode())
		{
			// End:0xED
			foreach __NFUN_313__(Class'Inventory.RadarTargetPickup', Chompy)
			{
				Chompy.__NFUN_279__();				
			}			
		}
	}
	return;
}

// obj decompile PLBase.PLBaseGameInfo.StoreChams

function StoreChams()
{
	local @NULL Lev;

	Lev = GetPlayer().GetEntryLevel();
	// End:0x73
	foreach Lev.__NFUN_304__(Class'Engine.Actor', CheckMe)
	{
		// End:0x52
		if(__NFUN_119__(TextureLoader(CheckMe), none))
		{
			texl = TextureLoader(CheckMe);
			// End:0x72
			continue;
		}
		// End:0x72
		if(__NFUN_119__(MeshLoader(CheckMe), none))
		{
			mesher = MeshLoader(CheckMe);
		}		
	}	
	// End:0x15A
	if(__NFUN_130__(__NFUN_119__(texl, none), __NFUN_119__(mesher, none)))
	{
		texl.ClearArray();
		mesher.ClearArray();
		// End:0x159
		foreach __NFUN_313__(Class'BasePeople.PersonPawn', checkpawn)
		{
			texl.AddTexture(checkpawn.Skins[0]);
			mesher.AddMesh(checkpawn.Mesh);
			// End:0x158
			if(__NFUN_119__(checkpawn.myHead, none))
			{
				texl.AddTexture(checkpawn.myHead.Skins[0]);
				mesher.AddMesh(checkpawn.myHead.Mesh);
			}			
		}		
	}
	return;
}
