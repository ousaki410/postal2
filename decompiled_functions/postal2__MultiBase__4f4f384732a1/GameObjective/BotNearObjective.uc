Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObjective.BotNearObjective'
function BotNearObjective()
{
	local @NULL B;

	// End:0xC4
	if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(MyBaseVolume, none), B.Pawn.IsInVolume(MyBaseVolume)), __NFUN_130__(__NFUN_114__(B.RouteGoal, self), __NFUN_176__(B.RouteDist, float(2500)))), __NFUN_130__(__NFUN_176__(__NFUN_225__(__NFUN_216__(Location, B.Pawn.Location)), BaseRadius), __NFUN_132__(B.bWasNearObjective, B.__NFUN_514__(self)))))
	{
		B.bWasNearObjective = true;
		return true;
	}
	B.bWasNearObjective = false;
	return false;
	return;
}
