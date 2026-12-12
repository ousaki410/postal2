Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameState.GetPlayerRanking'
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
