Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWin95LookAndFeel.FW_HitTest'
function FW_HitTest()
{
	local @NULL W;

	// End:0x51
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_179__(X, float(3)), __NFUN_178__(X, __NFUN_175__(W.WinWidth, float(3)))), __NFUN_179__(Y, float(3))), __NFUN_178__(Y, float(14))))
	{
		return 8;
	}
	// End:0x92
	if(__NFUN_132__(__NFUN_130__(__NFUN_176__(X, float(15)), __NFUN_176__(Y, float(3))), __NFUN_130__(__NFUN_176__(X, float(3)), __NFUN_176__(Y, float(15)))))
	{
		return 0;
	}
	// End:0xF3
	if(__NFUN_132__(__NFUN_130__(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(3))), __NFUN_176__(Y, float(15))), __NFUN_130__(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(15))), __NFUN_176__(Y, float(3)))))
	{
		return 2;
	}
	// End:0x154
	if(__NFUN_132__(__NFUN_130__(__NFUN_176__(X, float(15)), __NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(3)))), __NFUN_130__(__NFUN_176__(X, float(3)), __NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(15))))))
	{
		return 5;
	}
	// End:0x195
	if(__NFUN_130__(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(15))), __NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(15)))))
	{
		return 7;
	}
	// End:0x1A6
	if(__NFUN_176__(Y, float(3)))
	{
		return 1;
	}
	// End:0x1C7
	if(__NFUN_177__(Y, __NFUN_175__(W.WinHeight, float(3))))
	{
		return 6;
	}
	// End:0x1D8
	if(__NFUN_176__(X, float(3)))
	{
		return 3;
	}
	// End:0x1F9
	if(__NFUN_177__(X, __NFUN_175__(W.WinWidth, float(3))))
	{
		return 4;
	}
	return 10;
	return;
}
