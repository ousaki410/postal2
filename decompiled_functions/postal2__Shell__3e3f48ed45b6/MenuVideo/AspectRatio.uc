Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.AspectRatio'
function AspectRatio()
{
	local int width;

	A = width;
	B = Height;
	J0x16:

	// End:0x52 [Loop If]
	if(__NFUN_155__(B, 0))
	{
		tmp = A;
		A = B;
		B = int(__NFUN_173__(float(tmp), float(B)));
		// [Loop Continue]
		goto J0x16;
	}
	B = __NFUN_145__(Height, A);
	A = __NFUN_145__(__NFUN_144__(width, B), Height);
	Result = __NFUN_112__(__NFUN_112__(string(A), ":"), string(B));
	// End:0x150
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_123__(Result, "5:4"), __NFUN_123__(Result, "4:3")), __NFUN_123__(Result, "3:2")), __NFUN_123__(Result, "16:10")), __NFUN_123__(Result, "5:3")), __NFUN_123__(Result, "16:9")))
	{
		C = __NFUN_172__(float(width), float(Height));
		Result = string(C);
		// End:0x13F
		if(__NFUN_151__(__NFUN_125__(Result), 5))
		{
			Result = __NFUN_128__(Result, 5);
		}
		Result = __NFUN_112__(Result, ":1");
	}
	return Result;
	return;
}
