Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameState.PawnKilledByDude'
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
