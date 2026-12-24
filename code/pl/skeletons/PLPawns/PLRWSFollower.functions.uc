// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLRWSFollower.GameInfoIsNowValid

function GameInfoIsNowValid()
{
	local string MyGang;

	MyGang = Gang;
	// End:0x155
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 1)))
	{
		bPlayerIsEnemy = false;
		bPlayerHater = false;
		Gang = MyGang;
		// End:0xDB
		if(__NFUN_129__(P2GameInfo(Level.Game).TheyHateMeMode()))
		{
			bPlayerIsFriend = true;
			// End:0xD8
			if(__NFUN_177__(__NFUN_172__(HealthMax, float(4)), FriendDamageThreshold))
			{
				FriendDamageThreshold = __NFUN_172__(HealthMax, float(4));
			}			
		}
		else
		{
			J0xDB:

			// End:0x155 [Loop If]
			if(bHasViolentWeapon)
			{
				Inv = Inventory;
				J0xEF:

				// End:0x14C [Loop If]
				if(__NFUN_119__(Inv, none))
				{
					// End:0x135
					if(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), __NFUN_151__(int(P2Weapon(Inv).ViolenceRank), 0)))
					{
						DeleteInventory(Inv);
						// [Explicit Break]
						goto J0x14C;
					}
					Inv = Inv.Inventory;
					// [Loop Continue]
					goto J0xEF;
				}
				J0x14C:

				EvaluateWeapons();
				// [Loop Continue]
				goto J0xDB;
			}
		}
	}
	return;
}

// obj decompile PLPawns.PLRWSFollower.PostBeginPlay

event PostBeginPlay()
{
	super(AWPerson).PostBeginPlay();
	GameInfoIsNowValid();
	return;
}
