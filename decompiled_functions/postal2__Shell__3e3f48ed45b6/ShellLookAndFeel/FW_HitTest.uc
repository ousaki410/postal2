Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.FW_HitTest'
function FW_HitTest()
{
	local @NULL W;

	// End:0x5D
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_179__(X, float(3)), __NFUN_178__(X, __NFUN_175__(W.WinWidth, float(3)))), __NFUN_179__(Y, float(3))), __NFUN_178__(Y, float(__NFUN_147__(FrameT.H, 2)))))
	{
		return 8;
	}
	// End:0x9E
	if(__NFUN_132__(__NFUN_130__(__NFUN_176__(X, float(15)), __NFUN_176__(Y, float(3))), __NFUN_130__(__NFUN_176__(X, float(3)), __NFUN_176__(Y, float(15)))))
	{
		return 0;
	}
	// End:0xFF
	if(__NFUN_132__(__NFUN_130__(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(3))), __NFUN_176__(Y, float(15))), __NFUN_130__(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(15))), __NFUN_176__(Y, float(3)))))
	{
		return 2;
	}
	// End:0x160
	if(__NFUN_132__(__NFUN_130__(__NFUN_176__(X, float(15)), __NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(3)))), __NFUN_130__(__NFUN_176__(X, float(3)), __NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(15))))))
	{
		return 5;
	}
	// End:0x1A1
	if(__NFUN_130__(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(15))), __NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(15)))))
	{
		return 7;
	}
	// End:0x1B2
	if(__NFUN_176__(Y, float(3)))
	{
		return 1;
	}
	// End:0x1D3
	if(__NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(3))))
	{
		return 6;
	}
	// End:0x1E4
	if(__NFUN_176__(X, float(3)))
	{
		return 3;
	}
	// End:0x205
	if(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(3))))
	{
		return 4;
	}
	return 10;
	return;
}
