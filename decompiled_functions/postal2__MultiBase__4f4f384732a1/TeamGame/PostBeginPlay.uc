Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.PostBeginPlay'
function PostBeginPlay()
{
	local int i;

	// End:0x54
	if(__NFUN_151__(InitialBots, 0))
	{
		Teams[0] = GetRedTeam(int(__NFUN_174__(__NFUN_171__(0.5000000, float(InitialBots)), float(1))));
		Teams[1] = GetBlueTeam(int(__NFUN_174__(__NFUN_171__(0.5000000, float(InitialBots)), float(1))));		
	}
	else
	{
		Teams[0] = GetRedTeam(0);
		Teams[1] = GetBlueTeam(0);
	}
	i = 0;
	J0x79:

	// End:0x14E [Loop If]
	if(__NFUN_150__(i, 2))
	{
		Teams[i].TeamIndex = i;
		Teams[i].AI = __NFUN_278__(TeamAIType[i]);
		Teams[i].AI.Team = Teams[i];
		GameReplicationInfo.Teams[i] = Teams[i];
		__NFUN_231__(__NFUN_112__(__NFUN_112__(Teams[i].TeamName, " AI is "), string(Teams[i].AI)));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x79;
	}
	Teams[0].AI.EnemyTeam = Teams[1];
	Teams[1].AI.EnemyTeam = Teams[0];
	Teams[0].AI.SetObjectiveLists();
	Teams[1].AI.SetObjectiveLists();
	super.PostBeginPlay();
	return;
}
