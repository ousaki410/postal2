Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DMSquad.SetEnemy'
function SetEnemy()
{
	local @NULL B;

	// End:0x78
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(NewEnemy, none), __NFUN_152__(NewEnemy.Health, 0)), __NFUN_114__(NewEnemy.Controller, none)), __NFUN_130__(__NFUN_119__(Bot(NewEnemy.Controller), none), __NFUN_114__(Bot(NewEnemy.Controller).Squad, self))))
	{
		return;
	}
	// End:0x8A
	if(__NFUN_129__(AddEnemy(NewEnemy)))
	{
		return;
	}
	FindNewEnemyFor(B, __NFUN_130__(__NFUN_119__(B.Enemy, none), B.__NFUN_514__(SquadMembers.Enemy)));
	return;
}
