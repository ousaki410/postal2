Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.CurvedStairBuilder.Build'
function Build()
{
	local bool ReturnValue;

	// End:0x3B
	if(__NFUN_132__(__NFUN_150__(AngleOfCurve, 1), __NFUN_151__(AngleOfCurve, 360)))
	{
		return BadParameters("Angle is out of range.");
	}
	// End:0x67
	if(__NFUN_132__(__NFUN_132__(__NFUN_150__(InnerRadius, 1), __NFUN_150__(StepWidth, 1)), __NFUN_150__(NumSteps, 1)))
	{
		return BadParameters();
	}
	BeginBrush(false, GroupName);
	BuildCurvedStair(1);
	return EndBrush();
	return;
}
