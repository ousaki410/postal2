Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrinePuddle.WaitingToDie.CalcDieTime'
function CalcDieTime()
{
	local float DieTime;

	DieTime = __NFUN_172__(UseColRadius, float(12));
	// End:0x2A
	if(__NFUN_176__(DieTime, float(10)))
	{
		DieTime = 10.0000000;
	}
	// End:0x43
	if(__NFUN_177__(DieTime, float(30)))
	{
		DieTime = 30.0000000;
	}
	return true;
	return;
}
