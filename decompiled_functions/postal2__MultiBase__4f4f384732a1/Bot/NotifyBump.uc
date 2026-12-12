Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.NotifyBump'
event NotifyBump()
{
	local @NULL Other;

	__NFUN_118__('NotifyBump');
	P = Pawn(Other);
	// End:0x3A
	if(__NFUN_132__(__NFUN_114__(P, none), __NFUN_114__(P.Controller, none)))
	{
		return false;
	}
	Squad.SetEnemy(self, P);
	// End:0x60
	if(__NFUN_114__(Enemy, P))
	{
		return false;
	}
	// End:0x70
	if(CheckPathToGoalAround(P))
	{
		return false;
	}
	// End:0x94
	if(__NFUN_129__(AdjustAround(P)))
	{
		CancelCampFor(P.Controller);
	}
	return false;
	return;
}
