Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.InitGame'
event InitGame()
{
	local string Options;

	// End:0x14
	foreach __NFUN_304__(Class'MultiBase.LevelGameRules', LevelRules)
	{
		// End:0x14
		break;		
	}	
	// End:0x74
	if(__NFUN_114__(LevelRules, none))
	{
		LevelRules = __NFUN_278__(LevelRulesClass);
		__NFUN_231__(__NFUN_112__("DeathMatch::InitGame : No LevelGameRules in map, spawned ", string(LevelRules)));
	}
	super(GameInfo).InitGame(Options, Error);
	__NFUN_231__(__NFUN_112__(string(self), " Checking for game default mutators"));
	i = 0;
	J0xB7:

	// End:0x101 [Loop If]
	if(__NFUN_150__(i, MutList.Length))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " Adding "), MutList[i]));
		AddMutator(MutList[i], false);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB7;
	}
	SetGameSpeed(GameSpeed);
	MaxLives = __NFUN_250__(0, GetIntOption(Options, "MaxLives", MaxLives));
	// End:0x142
	if(__NFUN_151__(MaxLives, 0))
	{
		bForceRespawn = true;
	}
	GoalScore = __NFUN_250__(0, GetIntOption(Options, "GoalScore", GoalScore));
	TimeLimit = __NFUN_250__(0, GetIntOption(Options, "TimeLimit", TimeLimit));
	InOpt = ParseOption(Options, "AutoFillBots");
	// End:0x1F7
	if(__NFUN_123__(InOpt, ""))
	{
		bAutoFillBots = bool(InOpt);
		__NFUN_231__(__NFUN_112__("DeathMatch::InitGame : bAutoFillBots: ", string(bAutoFillBots)));
	}
	InOpt = ParseOption(Options, "AutoAdjust");
	// End:0x260
	if(__NFUN_123__(InOpt, ""))
	{
		bAdjustSkill = bool(InOpt);
		__NFUN_231__(__NFUN_112__("DeathMatch::InitGame : Adjust skill ", string(bAdjustSkill)));
	}
	InOpt = ParseOption(Options, "PlayersMustBeReady");
	// End:0x2D7
	if(__NFUN_123__(InOpt, ""))
	{
		bPlayersMustBeReady = bool(InOpt);
		__NFUN_231__(__NFUN_112__("DeathMatch::InitGame : PlayerMustBeReady: ", string(bPlayersMustBeReady)));
	}
	EnemyRosterName = ParseOption(Options, "DMTeam");
	// End:0x328
	if(__NFUN_122__(EnemyRosterName, ""))
	{
		// End:0x313
		if(bUsePickedRoster)
		{
			EnemyRosterName = PickedRoster;			
		}
		else
		{
			EnemyRosterName = LevelRules.GetRosterName();
		}
	}
	__NFUN_231__(__NFUN_112__("DeathMatch::InitGame : EnemyRosterName=", EnemyRosterName));
	// End:0x377
	if(bAutoFillBots)
	{
		InitialBots = __NFUN_250__(0, __NFUN_147__(MinPlayers, 1));		
	}
	else
	{
		MinPlayers = 0;
		InitialBots = 0;
		MinPlayers = __NFUN_251__(GetIntOption(Options, "MinPlayers", MinPlayers), 0, 8);
		InitialBots = __NFUN_251__(GetIntOption(Options, "NumBots", InitialBots), 0, 8);
	}
	RemainingTime = __NFUN_144__(60, TimeLimit);
	InOpt = ParseOption(Options, "WeaponStay");
	// End:0x447
	if(__NFUN_123__(InOpt, ""))
	{
		bWeaponStay = bool(InOpt);
		__NFUN_231__(__NFUN_112__("DeathMatch::InitGame : WeaponStay: ", string(bWeaponStay)));
	}
	// End:0x475
	if(bTournament)
	{
		bTournament = __NFUN_151__(GetIntOption(Options, "Tournament", 1), 0);		
	}
	else
	{
		bTournament = __NFUN_151__(GetIntOption(Options, "Tournament", 0), 0);
	}
	// End:0x4A6
	if(bTournament)
	{
		CheckReady();
	}
	bWaitForNetPlayers = __NFUN_155__(int(Level.NetMode), int(NM_Standalone));
	AdjustedDifficulty = BotDifficulty;
	return;
}
