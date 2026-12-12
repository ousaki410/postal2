Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonBase.GetTrajectoryPitch'
function GetTrajectoryPitch()
{
	local float dx;

	G = __NFUN_186__(Gravity);
	// End:0x70
	if(bCalcLowerTrajectory)
	{
		radian = __NFUN_190__(__NFUN_172__(__NFUN_175__(__NFUN_194__(projSpeed), __NFUN_193__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))))), __NFUN_171__(G, dx)));		
	}
	else
	{
		radian = __NFUN_190__(__NFUN_172__(__NFUN_174__(__NFUN_194__(projSpeed), __NFUN_193__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))))), __NFUN_171__(G, dx)));
	}
	ratio = __NFUN_172__(radian, 1.5707964);
	return int(__NFUN_171__(ratio, 16384.0000000));
	return;
}
