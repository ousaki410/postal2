Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.GetBotTeam'
function GetBotTeam()
{
	local int TeamBots;

	// End:0x11
	if(__NFUN_119__(EnemyRoster, none))
	{
		return EnemyRoster;
	}
	// End:0x51
	if(__NFUN_123__(EnemyRosterName, ""))
	{
		RosterClass = Class<MpTeamInfo>(DynamicLoadObject(EnemyRosterName, Class'Core.Class'));
		// End:0x51
		if(__NFUN_119__(RosterClass, none))
		{
			EnemyRoster = __NFUN_278__(RosterClass);
		}
	}
	// End:0x90
	if(__NFUN_114__(EnemyRoster, none))
	{
		RosterClass = Class<MpTeamInfo>(DynamicLoadObject(DefaultEnemyRosterClass, Class'Core.Class'));
		// End:0x90
		if(__NFUN_119__(RosterClass, none))
		{
			EnemyRoster = __NFUN_278__(RosterClass);
		}
	}
	EnemyRoster.Initialize(TeamBots);
	return EnemyRoster;
	return;
}
