Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.IsDefending'
function IsDefending()
{
	local @NULL B;

	// End:0x12
	if(__NFUN_254__(GetOrders(), 'Defend'))
	{
		return true;
	}
	return __NFUN_119__(B.GoalScript, none);
	return;
}
