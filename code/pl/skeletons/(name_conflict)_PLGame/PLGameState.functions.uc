// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.PLGameState.GetPlayerRanking

function GetPlayerRanking()
	{
		local string ReturnValue;

		// End:0x39
		if(bSpecialEnding)
		{
			// End:0x33
			if(__NFUN_130__(__NFUN_130__(__NFUN_129__(DidPlayerCheat()), bExpertMode), bInsaneoMode))
			{
				return ImpossibleRanking;				
			}
			else
			{
				return ApocalypseConquerorRanking;
			}
		}
		// End:0x9A
		if(__NFUN_129__(DidPlayerCheat()))
		{
			// End:0x5E
			if(__NFUN_130__(bExpertMode, bInsaneoMode))
			{
				return ImpossibleRanking;
			}
			// End:0x6D
			if(bExpertMode)
			{
				return ExpertRanking;
			}
			// End:0x7C
			if(bTheyHateMeMode)
			{
				return HateMeRanking;
			}
			// End:0x8B
			if(bInsaneoMode)
			{
				return InsaneoRanking;
			}
			// End:0x9A
			if(bHestonMode)
			{
				return HestonRanking;
			}
		}
		// End:0xC7
		if(__NFUN_154__(__NFUN_146__(__NFUN_146__(__NFUN_146__(__NFUN_146__(PeopleKilled, CatsKilled), ElephantsKilled), DogsKilled), ZombiesKilledOverall), 0))
		{
			return Killed0Ranking;
		}
		// End:0xE7
		if(__NFUN_177__(float(ChainsawKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return ChainsawRanking;
		}
		// End:0x11B
		if(__NFUN_130__(__NFUN_151__(LimbsHacked, LimbCutMin), __NFUN_151__(LimbsHacked, __NFUN_144__(__NFUN_146__(ZombiesKilledOverall, PeopleKilled), LimbCutRatio))))
		{
			return GhoulRanking;
		}
		// End:0x13B
		if(__NFUN_177__(float(CopsKilled), __NFUN_171__(float(PeopleKilled), 0.7500000)))
		{
			return CopKillerRanking;
		}
		// End:0x150
		if(__NFUN_151__(AnimalKills, PeopleKilled))
		{
			return AnimalKillerRanking;
		}
		// End:0x165
		if(__NFUN_151__(ZombiesKilledOverall, PeopleKilled))
		{
			return ZombieRanking;
		}
		// End:0x185
		if(__NFUN_177__(float(CockAsianKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return ButcherRanking;
		}
		// End:0x1A5
		if(__NFUN_177__(float(PUKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return GameDevRanking;
		}
		// End:0x1C5
		if(__NFUN_177__(float(FarciiKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return RedheadRanking;
		}
		// End:0x1E5
		if(__NFUN_177__(float(RobotKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return RobotRanking;
		}
		// End:0x205
		if(__NFUN_177__(float(BanditKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return BanditRanking;
		}
		// End:0x225
		if(__NFUN_177__(float(SurvivalistKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return SurvivalistRanking;
		}
		// End:0x245
		if(__NFUN_151__(MoneySpentOnVendors, __NFUN_144__(15, __NFUN_146__(ZombiesKilledOverall, PeopleKilled))))
		{
			return CapitalistRanking;
		}
		// End:0x273
		if(__NFUN_130__(__NFUN_151__(NutShots, 50), __NFUN_177__(float(NutShots), __NFUN_171__(float(PeopleKilled), 0.5000000))))
		{
			return NutShotRanking;
		}
		// End:0x293
		if(__NFUN_177__(float(ExecutionKills), __NFUN_171__(float(PeopleKilled), 0.4000000)))
		{
			return RevolverRanking;
		}
		// End:0x2BA
		if(__NFUN_177__(float(ShotgunHeadShot), __NFUN_171__(float(__NFUN_146__(ZombiesKilledOverall, PeopleKilled)), 0.5000000)))
		{
			return ShotgunRanking;
		}
		// End:0x2DA
		if(__NFUN_177__(float(RifleHeadShot), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return RifleKillerRanking;
		}
		// End:0x2FA
		if(__NFUN_177__(float(PeopleRoasted), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return FireKillerRanking;
		}
		// End:0x30C
		if(__NFUN_153__(SnowmenPeedOn, 6))
		{
			return PeeRanking;
		}
		// End:0x31E
		if(__NFUN_151__(CatsUsed, 80))
		{
			return CatSexRanking;
		}
		// End:0x330
		if(__NFUN_152__(PeopleKilled, 5))
		{
			return Killed1Ranking;
		}
		// End:0x342
		if(__NFUN_152__(PeopleKilled, 50))
		{
			return Killed2Ranking;
		}
		// End:0x354
		if(__NFUN_152__(PeopleKilled, 100))
		{
			return Killed3Ranking;
		}
		// End:0x369
		if(__NFUN_152__(PeopleKilled, 300))
		{
			return Killed4Ranking;
		}
		// End:0x37E
		if(__NFUN_152__(PeopleKilled, 600))
		{
			return Killed5Ranking;
		}
		// End:0x393
		if(__NFUN_152__(PeopleKilled, 800))
		{
			return Killed6Ranking;
		}
		// End:0x3A8
		if(__NFUN_152__(PeopleKilled, 1000))
		{
			return Killed7Ranking;
		}
		// End:0x3BD
		if(__NFUN_152__(PeopleKilled, 1500))
		{
			return Killed8Ranking;
		}
		// End:0x3D2
		if(__NFUN_152__(PeopleKilled, 2000))
		{
			return Killed9Ranking;
		}
		// End:0x3E7
		if(__NFUN_152__(PeopleKilled, 4000))
		{
			return Killed10Ranking;
		}
		return Killed11Ranking;
		return;
	}

// obj decompile (name_conflict)_PLGame.PLGameState.GetPlayerRankingSpeedRun

function GetPlayerRankingSpeedRun()
	{
		local string ReturnValue;

		// End:0x5F
		if(__NFUN_129__(DidPlayerCheat()))
		{
			// End:0x20
			if(__NFUN_178__(TimeElapsed, 3600.0000000))
			{
				return MegaSpeedRanking;
			}
			// End:0x35
			if(__NFUN_178__(TimeElapsed, 4500.0000000))
			{
				return UltraSpeedRanking;
			}
			// End:0x4A
			if(__NFUN_178__(TimeElapsed, 5400.0000000))
			{
				return SuperSpeedRanking;
			}
			// End:0x5F
			if(__NFUN_178__(TimeElapsed, 6300.0000000))
			{
				return SpeedRanking;
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLGameState.PawnKilledByDude

function PawnKilledByDude()
	{
		local @NULL Victim;

		bValid = true;
		i = 0;
		J0x0F:

		// End:0x46 [Loop If]
		if(__NFUN_150__(i, InvalidDudeKills.Length))
		{
			// End:0x3C
			if(__NFUN_114__(DamageType, InvalidDudeKills[i]))
			{
				bValid = false;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x0F;
		}
		// End:0x211
		if(bValid)
		{
			// End:0x6A
			if(Victim.__NFUN_303__('CockButchers'))
			{
				__NFUN_165__(CockAsianKills);
			}
			// End:0x9B
			if(__NFUN_132__(Victim.__NFUN_303__('PUGamesBoss'), Victim.__NFUN_303__('PUGamesEmployee')))
			{
				__NFUN_165__(PUKills);
			}
			// End:0xCC
			if(__NFUN_132__(Victim.__NFUN_303__('Farcii'), Victim.__NFUN_303__('ZackWard')))
			{
				__NFUN_165__(FarciiKills);
			}
			// End:0xE7
			if(Victim.__NFUN_303__('VendACurePawn'))
			{
				__NFUN_165__(RobotKills);
			}
			// End:0x118
			if(__NFUN_132__(Victim.__NFUN_303__('Bandits'), Victim.__NFUN_303__('BanditLeader')))
			{
				__NFUN_165__(BanditKills);
			}
			// End:0x149
			if(__NFUN_132__(Victim.__NFUN_303__('Survivalist'), Victim.__NFUN_303__('SurvivalistMinigunner')))
			{
				__NFUN_165__(SurvivalistKills);
			}
			// End:0x1D2
			if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(Victim.__NFUN_303__('CatPawn'), Victim.__NFUN_303__('DogPawn')), Victim.__NFUN_303__('CowPawn')), Victim.__NFUN_303__('ElephantPawn')), Victim.__NFUN_303__('LabMonkey')), Victim.__NFUN_303__('RaptorKill')))
			{
				__NFUN_165__(AnimalKills);
			}
			// End:0x211
			if(__NFUN_132__(Victim.__NFUN_303__('PLMikeJ'), Victim.__NFUN_303__('PLCowBossPawn')))
			{
				__NFUN_165__(PeopleKilled);
				__NFUN_165__(ZombiesKilledOverall);
				__NFUN_165__(AnimalKills);
			}
		}
		super(GameState).PawnKilledByDude(Victim, DamageType);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLGameState.RemovePersistanceForNewDay

function RemovePersistanceForNewDay()
	{
		local @NULL PlayerPawn;

		super(GameState).RemovePersistanceForNewDay(PlayerPawn);
		// End:0x1F
		if(__NFUN_154__(CurrentDay, 6))
		{
			CurrentHaters.Length = 0;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.PLGameState.SetDynamicVariable

function SetDynamicVariable()
	{
		local name VarName;

		// End:0xA1
		if(__NFUN_130__(__NFUN_154__(int(VarType), int(0)), __NFUN_180__(Number, float(1))))
		{
			// End:0x8A
			if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_254__(VarName, 'WhizzedOn_BackyardSnowman'), __NFUN_254__(VarName, 'WhizzedOn_BookRepoSnowman')), __NFUN_254__(VarName, 'WhizzedOn_HumanSnowtipede')), __NFUN_254__(VarName, 'WhizzedOn_GhettoSnowman')), __NFUN_254__(VarName, 'WhizzedOn_PoliceGarageSnowman')), __NFUN_254__(VarName, 'WhizzedOn_HouseSnowman')))
			{
				__NFUN_165__(SnowmenPeedOn);
			}
			// End:0xA1
			if(__NFUN_254__(VarName, 'ApocalypseConquerorEnding'))
			{
				bSpecialEnding = true;
			}
		}
		super(GameState).SetDynamicVariable(VarName, VarType, Operator, Number, Text, bCurrentDayOnly);
		return;
	}
