Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.InitGame'
event InitGame()
{
	local string Options;

	super.InitGame(Options, Error);
	bSpawnInTeamArea = __NFUN_132__(bSpawnInTeamArea, LevelRules.GetSpawnInTeamArea());
	InOpt = ParseOption(Options, "RedTeamAI");
	// End:0xA2
	if(__NFUN_123__(InOpt, ""))
	{
		__NFUN_231__(__NFUN_112__("RedTeamAI: ", InOpt));
		InType = Class<TeamAI>(DynamicLoadObject(InOpt, Class'Core.Class'));
		// End:0xA2
		if(__NFUN_119__(InType, none))
		{
			TeamAIType[0] = InType;
		}
	}
	InOpt = ParseOption(Options, "BlueTeamAI");
	// End:0x115
	if(__NFUN_123__(InOpt, ""))
	{
		__NFUN_231__(__NFUN_112__("BlueTeamAI: ", InOpt));
		InType = Class<TeamAI>(DynamicLoadObject(InOpt, Class'Core.Class'));
		// End:0x115
		if(__NFUN_119__(InType, none))
		{
			TeamAIType[1] = InType;
		}
	}
	RedOpt = ParseOption(Options, "RedTeam");
	BlueOpt = ParseOption(Options, "BlueTeam");
	// End:0x17D
	if(__NFUN_130__(__NFUN_123__(RedOpt, ""), __NFUN_123__(BlueOpt, "")))
	{
		RedTeamName = RedOpt;
		BlueTeamName = BlueOpt;		
	}
	else
	{
		// End:0x1A1
		if(__NFUN_154__(TeamSelectionMode, 1))
		{
			RedTeamName = PickedRedTeam;
			BlueTeamName = PickedBlueTeam;			
		}
		else
		{
			// End:0x1D9
			if(__NFUN_154__(TeamSelectionMode, 2))
			{
				RedTeamName = LevelRules.GetTeamRosterName(0);
				BlueTeamName = LevelRules.GetTeamRosterName(1);
			}
		}
	}
	// End:0x223
	if(__NFUN_132__(__NFUN_132__(__NFUN_154__(TeamSelectionMode, 0), __NFUN_122__(RedTeamName, "")), __NFUN_122__(BlueTeamName, "")))
	{
		Class'MultiBase.MpTeamInfo'.static.FindRandomTeams(self, __NFUN_176__(__NFUN_195__(), 0.3000000), RedTeamName, BlueTeamName);
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("TeamGame::InitGame : RedTeamName=", RedTeamName), " BlueTeamName="), BlueTeamName));
	InOpt = ParseOption(Options, "FF");
	// End:0x29D
	if(__NFUN_123__(InOpt, ""))
	{
		FriendlyFireScale = __NFUN_244__(1.0000000, float(InOpt));
	}
	InOpt = ParseOption(Options, "FriendlyFireScale");
	// End:0x2E1
	if(__NFUN_123__(InOpt, ""))
	{
		FriendlyFireScale = __NFUN_244__(1.0000000, float(InOpt));
	}
	InOpt = ParseOption(Options, "BalanceTeams");
	// End:0x327
	if(__NFUN_123__(InOpt, ""))
	{
		bBalanceTeams = bool(InOpt);
		bPlayersBalanceTeams = bBalanceTeams;
	}
	__NFUN_231__(__NFUN_168__("TeamGame::InitGame : bBalanceTeams", string(bBalanceTeams)));
	return;
}
