Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.Flies.Timer'
function Timer()
{
	local @NULL randvect;

	__NFUN_184__(AccDir.X, dir1);
	__NFUN_185__(AccDir.Y, __NFUN_172__(dir1, float(2)));
	__NFUN_184__(AccDir.Z, __NFUN_172__(dir1, float(3)));
	// End:0x72
	if(__NFUN_130__(__NFUN_177__(AccDir.X, 1.0000000), __NFUN_177__(dir1, float(0))))
	{
		dir1 = __NFUN_169__(dir1);		
	}
	else
	{
		// End:0xA2
		if(__NFUN_130__(__NFUN_176__(AccDir.X, -1.0000000), __NFUN_176__(dir1, float(0))))
		{
			dir1 = __NFUN_169__(dir1);
		}
	}
	randvect = __NFUN_226__(AccDir);
	Emitters[0].Acceleration = __NFUN_213__(__NFUN_171__(__NFUN_195__(), float(100)), randvect);
	return;
}
