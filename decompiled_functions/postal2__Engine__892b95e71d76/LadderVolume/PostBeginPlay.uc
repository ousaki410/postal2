Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LadderVolume.PostBeginPlay'
simulated function PostBeginPlay()
{
	local @NULL L;

	super.PostBeginPlay();
	LookDir = Vector(WallDir);
	// End:0x139
	if(__NFUN_130__(__NFUN_129__(bAutoPath), __NFUN_181__(LookDir.Z, float(0))))
	{
		ClimbDir = vect(0.0000000, 0.0000000, 1.0000000);
		L = LadderList;
		J0x50:

		// End:0x102 [Loop If]
		if(__NFUN_119__(L, none))
		{
			M = LadderList;
			J0x66:

			// End:0xEB [Loop If]
			if(__NFUN_119__(M, none))
			{
				// End:0xD4
				if(__NFUN_119__(M, L))
				{
					Dir = __NFUN_226__(__NFUN_216__(M.Location, L.Location));
					// End:0xC8
					if(__NFUN_176__(__NFUN_219__(Dir, ClimbDir), float(0)))
					{
						__NFUN_221__(Dir, float(-1));
					}
					__NFUN_223__(ClimbDir, Dir);
				}
				M = M.LadderList;
				// [Loop Continue]
				goto J0x66;
			}
			L = L.LadderList;
			// [Loop Continue]
			goto J0x50;
		}
		ClimbDir = __NFUN_226__(ClimbDir);
		// End:0x139
		if(__NFUN_176__(__NFUN_219__(ClimbDir, vect(0.0000000, 0.0000000, 1.0000000)), float(0)))
		{
			__NFUN_221__(ClimbDir, float(-1));
		}
	}
	return;
}
