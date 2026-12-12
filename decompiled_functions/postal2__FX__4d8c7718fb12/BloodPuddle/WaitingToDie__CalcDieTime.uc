Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.BloodPuddle.WaitingToDie.CalcDieTime'
function CalcDieTime()
{
	local float DieTime;

	// End:0x50
	if(__NFUN_129__(IsLeaking))
	{
		DieTime = __NFUN_172__(UseColRadius, float(6));
		// End:0x35
		if(__NFUN_176__(DieTime, float(20)))
		{
			DieTime = 20.0000000;
		}
		// End:0x4E
		if(__NFUN_177__(DieTime, float(60)))
		{
			DieTime = 60.0000000;
		}
		return true;
	}
	return false;
	return;
}
