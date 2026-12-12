Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.artery.PumpingHigh.Timer'
function Timer()
{
	__NFUN_185__(Emitters[0].StartVelocityRange.Z.Max, float(ZRangeDelta));
	__NFUN_185__(Emitters[0].StartVelocityRange.Z.Min, float(ZRangeDelta));
	// End:0x73
	if(__NFUN_176__(Emitters[0].StartVelocityRange.Z.Min, float(ZRangeMinBeforeChange)))
	{
		__NFUN_113__('PumpingWait');
	}
	return;
}
