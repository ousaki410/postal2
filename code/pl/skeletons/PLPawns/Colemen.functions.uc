// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.Colemen.GameInfoIsNowValid

function GameInfoIsNowValid()
{
	local string MyGang;

	MyGang = Gang;
	// End:0x17A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 3)), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(P2GameInfoSingle(Level.Game).IsPlayerReadyForHome())))
	{
		bPlayerIsEnemy = false;
		bPlayerHater = false;
		Gang = MyGang;
		// End:0x100
		if(__NFUN_129__(P2GameInfo(Level.Game).TheyHateMeMode()))
		{
			bPlayerIsFriend = true;
			// End:0xFD
			if(__NFUN_177__(__NFUN_172__(HealthMax, float(4)), FriendDamageThreshold))
			{
				FriendDamageThreshold = __NFUN_172__(HealthMax, float(4));
			}			
		}
		else
		{
			J0x100:

			// End:0x17A [Loop If]
			if(bHasViolentWeapon)
			{
				Inv = Inventory;
				J0x114:

				// End:0x171 [Loop If]
				if(__NFUN_119__(Inv, none))
				{
					// End:0x15A
					if(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), __NFUN_151__(int(P2Weapon(Inv).ViolenceRank), 0)))
					{
						DeleteInventory(Inv);
						// [Explicit Break]
						goto J0x171;
					}
					Inv = Inv.Inventory;
					// [Loop Continue]
					goto J0x114;
				}
				J0x171:

				EvaluateWeapons();
				// [Loop Continue]
				goto J0x100;
			}
		}
	}
	return;
}

// obj decompile PLPawns.Colemen.PostBeginPlay

simulated function PostBeginPlay()
{
	super(AWPerson).PostBeginPlay();
	bIsFeminine = false;
	bIsGhetto = false;
	SetAnimWalking();
	GameInfoIsNowValid();
	return;
}

// obj decompile PLPawns.Colemen.SetAnimWalking

simulated function SetAnimWalking()
{
	super(P2MoCapPawn).SetAnimWalking();
	// End:0x24
	if(__NFUN_254__(MovementAnims[0], 's_walk4'))
	{
		MovementAnims[0] = 's_walk1';
	}
	// End:0x42
	if(__NFUN_254__(MovementAnims[1], 's_walk4'))
	{
		MovementAnims[1] = 's_walk1';
	}
	// End:0x62
	if(__NFUN_254__(MovementAnims[2], 's_walk4'))
	{
		MovementAnims[2] = 's_walk1';
	}
	// End:0x82
	if(__NFUN_254__(MovementAnims[3], 's_walk4'))
	{
		MovementAnims[3] = 's_walk1';
	}
	return;
}

// obj decompile PLPawns.Colemen.SetupDialog

function SetupDialog()
{
	super(P2MoCapPawn).SetupDialog();
	// End:0x29
	if(bStartupRandomization)
	{
		RandomizeAttribute(VoicePitch, 0.2000000, 1.7500000, 1.3500000);
	}
	return;
}
