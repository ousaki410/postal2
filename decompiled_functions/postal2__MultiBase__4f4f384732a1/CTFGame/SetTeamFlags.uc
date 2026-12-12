Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFGame.SetTeamFlags'
function SetTeamFlags()
{
	local @NULL f;

	// End:0xE8
	foreach __NFUN_304__(Class'MultiBase.CTFFlag', f)
	{
		f.Team = Teams[int(f.TeamNum)];
		f.Team.HomeBase = f.HomeBase;
		CTFTeamAI(f.Team.AI).FriendlyFlag = f;
		// End:0xC3
		if(__NFUN_154__(int(f.TeamNum), 0))
		{
			CTFTeamAI(Teams[1].AI).EnemyFlag = f;
			// End:0xE7
			continue;
		}
		CTFTeamAI(Teams[0].AI).EnemyFlag = f;		
	}	
	return;
}
