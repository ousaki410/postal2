Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.InitLogging'
function InitLogging()
{
	local Class MyGameStatsClass;

	// End:0x35
	if(__NFUN_132__(__NFUN_132__(__NFUN_129__(bEnableStatLogging), __NFUN_129__(bLoggingGame)), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))))
	{
		return;
	}
	MyGameStatsClass = Class<GameStats>(DynamicLoadObject(GameStatsClass, Class'Core.Class'));
	// End:0x98
	if(__NFUN_119__(MyGameStatsClass, none))
	{
		GameStats = __NFUN_278__(MyGameStatsClass);
		// End:0x95
		if(__NFUN_114__(GameStats, none))
		{
			__NFUN_231__("Could not create Stats Object");
		}		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__("Error loading GameStats [", GameStatsClass), "]"));
	}
	return;
}
