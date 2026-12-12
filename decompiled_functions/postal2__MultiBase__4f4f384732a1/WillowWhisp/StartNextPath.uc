Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.WillowWhisp.StartNextPath'
function StartNextPath()
{
	local bool ReturnValue;

	// End:0x11
	if(__NFUN_154__(Position, NumPoints))
	{
		return false;
	}
	Velocity = __NFUN_213__(float(1000), __NFUN_226__(__NFUN_216__(WayPoints[Position], Location)));
	__NFUN_299__(Rotator(Velocity));
	Sleeptime = __NFUN_172__(__NFUN_225__(__NFUN_216__(WayPoints[Position], Location)), float(1000));
	__NFUN_165__(Position);
	return true;
	return;
}
