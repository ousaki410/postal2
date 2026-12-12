Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.SetEnemy'
function SetEnemy()
{
	local @NULL B;

	// End:0xCA
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(NewEnemy, B.Enemy), __NFUN_114__(NewEnemy, none)), NewEnemy.bAmbientCreature), __NFUN_152__(NewEnemy.Health, 0)), __NFUN_114__(NewEnemy.Controller, none)), __NFUN_130__(__NFUN_119__(Bot(NewEnemy.Controller), none), __NFUN_132__(__NFUN_114__(Bot(NewEnemy.Controller).Squad, self), __NFUN_114__(Bot(NewEnemy.Controller).Squad, none)))))
	{
		return;
	}
	// End:0x178
	if(__NFUN_130__(__NFUN_119__(Team, none), Team.AI.FriendlyToward(NewEnemy)))
	{
		// End:0x175
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(NewEnemy.Controller.PlayerReplicationInfo, none), __NFUN_114__(NewEnemy.Controller.PlayerReplicationInfo.Team, Team)), __NFUN_129__(MergeEnemiesFrom(Team.AI.FindSquadOf(NewEnemy.Controller)))))
		{
			return;
		}		
	}
	else
	{
		// End:0x18A
		if(__NFUN_129__(AddEnemy(NewEnemy)))
		{
			return;
		}
	}
	M = SquadMembers;
	J0x195:

	// End:0x1F2 [Loop If]
	if(__NFUN_119__(M, none))
	{
		FindNewEnemyFor(M, __NFUN_130__(__NFUN_119__(M.Enemy, none), M.__NFUN_514__(M.Enemy)));
		M = M.NextSquadMember;
		// [Loop Continue]
		goto J0x195;
	}
	return;
}
