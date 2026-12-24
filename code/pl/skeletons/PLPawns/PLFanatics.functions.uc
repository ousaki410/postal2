// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLFanatics.GameInfoIsNowValid

function GameInfoIsNowValid()
{
	local string MyGang;

	MyGang = Gang;
	// End:0x156
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 4)))
	{
		bPlayerIsEnemy = false;
		bPlayerHater = false;
		Gang = MyGang;
		// End:0xDC
		if(__NFUN_129__(P2GameInfo(Level.Game).TheyHateMeMode()))
		{
			bPlayerIsFriend = true;
			// End:0xD9
			if(__NFUN_177__(__NFUN_172__(HealthMax, float(4)), FriendDamageThreshold))
			{
				FriendDamageThreshold = __NFUN_172__(HealthMax, float(4));
			}			
		}
		else
		{
			J0xDC:

			// End:0x156 [Loop If]
			if(bHasViolentWeapon)
			{
				Inv = Inventory;
				J0xF0:

				// End:0x14D [Loop If]
				if(__NFUN_119__(Inv, none))
				{
					// End:0x136
					if(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), __NFUN_151__(int(P2Weapon(Inv).ViolenceRank), 0)))
					{
						DeleteInventory(Inv);
						// [Explicit Break]
						goto J0x14D;
					}
					Inv = Inv.Inventory;
					// [Loop Continue]
					goto J0xF0;
				}
				J0x14D:

				EvaluateWeapons();
				// [Loop Continue]
				goto J0xDC;
			}
		}
	}
	return;
}

// obj decompile PLPawns.PLFanatics.PostBeginPlay

event PostBeginPlay()
{
	super(AWPerson).PostBeginPlay();
	GameInfoIsNowValid();
	return;
}

// obj decompile PLPawns.PLFanatics.PreBeginPlay

function PreBeginPlay()
{
	super(P2MoCapPawn).PreBeginPlay();
	ChameleonOnlyHasGender = 1;
	return;
}
