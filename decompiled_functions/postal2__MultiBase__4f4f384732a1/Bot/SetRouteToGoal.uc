Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SetRouteToGoal'
function SetRouteToGoal()
{
	local @NULL A;

	// End:0x19
	if(__NFUN_520__(A))
	{
		MoveTarget = A;		
	}
	else
	{
		MoveTarget = __NFUN_517__(A);
	}
	// End:0x77
	if(__NFUN_114__(MoveTarget, none))
	{
		// End:0x75
		if(__NFUN_130__(bSoaking, __NFUN_155__(int(Physics), int(2))))
		{
			SoakStop(__NFUN_112__("COULDN'T FIND ROUTE TO ", string(A)));
		}
		return false;
	}
	SetAttractionState();
	return true;
	return;
}
